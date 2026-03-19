import * as modeling from "@jscad/modeling";

export function js_puck(radius, height) {
  return modeling.primitives.cylinder({
    radius,
    height,
    segments: 48,
  });
}

export function js_lug(width, depth, height) {
  return modeling.booleans.union(
    modeling.primitives.cuboid({
      size: [width, depth, height],
    }),
    modeling.transforms.translate(
      [0, depth * 0.45, 0],
      modeling.primitives.sphere({
        radius: depth * 0.4,
        segments: 24,
      }),
    ),
  );
}
