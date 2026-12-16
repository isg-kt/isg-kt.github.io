document.querySelectorAll(".jekyll-chart-source").forEach((sourceElement) => {
  const chartId = sourceElement.dataset.chartId;
  const chartKind = sourceElement.dataset.chartKind;
  const source = JSON.parse(sourceElement.textContent);

  if (chartKind === "2d") {
    const board = JXG.JSXGraph.initBoard(chartId, {
      boundingbox: [-7, 5, 7, -5],
      axis: true,
      showCopyright: false,
      showNavigation: true,
    });

    new Function("board", "chartId", "JXG", source)(board, chartId, JXG);
    sourceElement.remove();

    return;
  }

  const plot = (data, layout = {}) =>
    Plotly.newPlot(chartId, data, layout, { responsive: true });

  new Function("chartId", "Plotly", "plot", source)(chartId, Plotly, plot);
  sourceElement.remove();
});
