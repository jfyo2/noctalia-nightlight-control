function update()
  barWidget.setGlyph("moon-stars")
  --barWidget.setText("Nightlight Control")
end

function onClick()
  noctalia.togglePanel("jfyo2/nightlight-control:panel")
end
