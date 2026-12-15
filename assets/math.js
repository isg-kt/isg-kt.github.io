mermaid.initialize({ startOnLoad: false });

document.querySelectorAll("code.language-mermaid").forEach((code) => {
  const diagram = document.createElement("div");
  diagram.className = "mermaid";
  diagram.textContent = code.textContent;
  (code.closest(".highlighter-rouge") || code.closest("pre")).replaceWith(
    diagram,
  );
});

mermaid.run({ querySelector: ".mermaid" });

renderMathInElement(document.body, {
  delimiters: [
    { left: "$$", right: "$$", display: true },
    { left: "\\[", right: "\\]", display: true },
    { left: "\\(", right: "\\)", display: false },
    { left: "$", right: "$", display: false },
  ],
  throwOnError: false,
});
