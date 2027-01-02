// Checks the tables of every click demo against `.devbook/design/components.md#data-table`.
// Run from the repository root: dotnet run scripts/check-demo.cs [demo.html ...]

using System.Text.RegularExpressions;

var demos = args.Length > 0
    ? args
    : Directory.GetFiles(".devbook", "*demo.html", SearchOption.AllDirectories);
if (demos.Length == 0)
{
    Console.Error.WriteLine("No demo found under .devbook/. Run from the repository root.");
    return 1;
}

var problems = 0;
var warnings = 0;
foreach (var demo in demos)
{
    // Blank what is not markup, and keep the newlines so a line number still holds.
    var html = Regex.Replace(
        File.ReadAllText(demo),
        @"<!--.*?-->|<script\b.*?</script>|<style\b.*?</style>",
        match => Regex.Replace(match.Value, @"[^\n]", " "),
        RegexOptions.Singleline);

    int LineOf(int index) => html.AsSpan(0, index).Count('\n') + 1;

    void Report(int index, string message)
    {
        problems++;
        Console.Error.WriteLine($"{demo}:{LineOf(index)}: {message}");
    }

    foreach (Match table in Regex.Matches(html, @"<table class=""data"".*?</table>", RegexOptions.Singleline))
    {
        var wrap = Regex.Match(html[..table.Index], @"<div class=""table-wrap""([^>]*)>\s*$").Groups[1];
        if (!wrap.Success)
        {
            Report(table.Index, "a data table sits directly inside a <div class=\"table-wrap\">, so it scrolls inside its card.");
        }
        else if (!Regex.IsMatch(wrap.Value, @"role=""region""")
            || !Regex.IsMatch(wrap.Value, @"aria-label=""[^""]+""")
            || !Regex.IsMatch(wrap.Value, @"tabindex=""0"""))
        {
            // A warning, because tables that landed before this check still miss it.
            warnings++;
            Console.WriteLine($"{demo}:{LineOf(table.Index)}: warning: a table's scroll area needs role=\"region\", an aria-label, and tabindex=\"0\".");
        }

        // A column whose header is hidden text holds actions, and a row without one leaves it empty.
        var actionColumns = Cells(Regex.Match(table.Value, @"<thead.*?</thead>", RegexOptions.Singleline).Value, "th")
            .Where(cell => VisibleText(cell.Content) == "")
            .Select(cell => cell.Column)
            .ToHashSet();

        foreach (Match body in Regex.Matches(table.Value, @"<tbody.*?</tbody>", RegexOptions.Singleline))
        foreach (Match row in Regex.Matches(body.Value, @"<tr\b([^>]*)>.*?</tr>", RegexOptions.Singleline))
        {
            if (Regex.IsMatch(row.Groups[1].Value, @"class=""[^""]*\bediting\b"))
            {
                continue;
            }

            foreach (var cell in Cells(row.Value, "td"))
            {
                var index = table.Index + body.Index + row.Index + cell.Index;
                var empty = Regex.Replace(cell.Content, @"</?span\b[^>]*>", "").Trim() == "";
                if (empty && !actionColumns.Contains(cell.Column))
                {
                    Report(index, $"column {cell.Column + 1} is empty; a cell without a value shows a dash with hidden text.");
                }
                else if (VisibleText(cell.Content) == "—" && !cell.Content.Contains("sr-only"))
                {
                    Report(index, $"column {cell.Column + 1} shows a dash without the hidden text that says there is no value.");
                }
            }
        }
    }
}

Console.WriteLine($"{demos.Length} demo(s) checked, {problems} problem(s), {warnings} warning(s).");
return problems == 0 ? 0 : 1;

static string VisibleText(string content) => Regex.Replace(
    Regex.Replace(content, @"<span class=""sr-only"">.*?</span>", "", RegexOptions.Singleline),
    "<[^>]+>",
    "").Trim();

static IEnumerable<(int Index, int Column, string Content)> Cells(string row, string tag)
{
    var column = 0;
    foreach (Match cell in Regex.Matches(row, $@"<{tag}\b([^>]*)>(.*?)</{tag}>", RegexOptions.Singleline))
    {
        yield return (cell.Index, column, cell.Groups[2].Value);
        var span = Regex.Match(cell.Groups[1].Value, @"colspan=""(\d+)""");
        column += span.Success ? int.Parse(span.Groups[1].Value) : 1;
    }
}
