const { Plugin } = require("obsidian");

// Obsidian's built-in renderer picks up `code.language-mermaid` in a markdown
// post-processor, and Mermaid Next only handles the `mermaid-next` fence. A very
// low sortOrder makes this run before both, so we re-tag plain mermaid blocks and
// Mermaid Next renders them. Only reading view, embeds, hover previews and
// exported views go through post-processors; Live Preview widgets do not.
module.exports = class MermaidPlainAlias extends Plugin {
  onload() {
    this.registerMarkdownPostProcessor((el) => {
      for (const code of el.findAll("code.language-mermaid")) {
        code.removeClass("language-mermaid");
        code.addClass("language-mermaid-next");
      }
    }, -1000);
  }
};
