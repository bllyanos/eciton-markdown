# tetramorium-markdown

Markdown to HTML for [Tetramorium](https://github.com/bllyanos/tetramorium-lang), also for texts that strangers write, like comments.

**Status: experimental**, like Tetramorium itself. The API can change with every version. It needs Tetramorium 0.7.

## Installation

```sh
terium add github.com/bllyanos/tetramorium-markdown
```

## Usage

```terium
import io
import markdown

fn main() do
  io.print(markdown.to_html("It is **hot**.").value)  # => <p>It is <strong>hot</strong>.</p>
end
```

The result has the type `Html`, so a template takes it as it is:

```terium
import markdown

fn show(comment: String) Html do
  text = markdown.to_html(comment, markdown.Options(links: true, rel: "nofollow ugc"))
  html"<article>#{text}</article>"
end
```

| | |
| --- | --- |
| `to_html(text)`, `to_html(text, options)` | HTML |
| `to_text(text)` | only the text, for a preview or a search |
| `parse(text)` | the parts of the text as values, for example to collect the headings |
| `render(blocks)` | HTML of these parts |

| Option | |
| --- | --- |
| `links` | makes links of plain addresses like `https://example.com` |
| `rel` | the `rel` attribute of all links |
| `trusted` | passes HTML in the text through, and links to any address. Only for texts that you trust, as it can contain scripts |

## What it understands

All of [CommonMark 0.31.2](https://spec.commonmark.org/0.31.2/): it passes all 652 examples of the specification. Also these,
as on GitHub:

- tables,
- task lists, like `- [x] done`,
- `~~strikethrough~~`.

Not included: footnotes, `id` attributes of headings, and colors for code. The language of a code block is in its class, like
`language-sql`, where scripts such as highlight.js look for it.

## Safety

- **HTML in the text is shown** and not executed.
- **Links** only lead to web pages, email addresses, phone numbers and paths of the same site. Of `[a](javascript:x)`, only the text stays.
- **Images** load from the servers in the text, which then see who reads the page. To prevent this, set a `Content-Security-Policy`.
- **Malicious texts** do not take unusually long. Still limit the length of what users send, as a long text takes longer than a short one.

## Development

```sh
./test.sh    # downloads the examples of the specification once
```

## License

MIT or Apache-2.0, as you like. The list of entities in `data` comes from the HTML standard.
