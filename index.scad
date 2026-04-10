use <./support.js>

puck_radius = is_undef(puck_radius) ? 7 : puck_radius;
puck_height = is_undef(puck_height) ? 8 : puck_height;
show_lug = is_undef(show_lug) ? true : show_lug;
lug_width = is_undef(lug_width) ? 12 : lug_width;
lug_depth = is_undef(lug_depth) ? 7 : lug_depth;
lug_height = is_undef(lug_height) ? 4 : lug_height;
lug_spacing = is_undef(lug_spacing) ? 15 : lug_spacing;

union() {
  js_puck(puck_radius, puck_height);
  if(show_lug)
    translate([lug_spacing, 0, 0]) js_lug(lug_width, lug_depth, lug_height);
}
