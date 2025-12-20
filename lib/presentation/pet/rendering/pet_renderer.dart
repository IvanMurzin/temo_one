import "dart:math";
import "dart:ui" show lerpDouble;

import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "layers/accessories_layer.dart";
import "layers/body_layer.dart";
import "layers/dirt_overlay_layer.dart";
import "layers/ear_inner_layer.dart";
import "layers/face_layer.dart";
import "layers/fx_layer.dart";
import "layers/head_layer.dart";
import "layers/limbs_layer.dart";
import "layers/pattern_layer.dart";
import "layers/paw_details_layer.dart";
import "layers/shadow_layer.dart";
import "layers/state_overlays_layer.dart";
import "layers/tail_layer.dart";
import "layout/pet_layout.dart";
import "model/pet_render_input.dart";
import "style/pet_paint_factory.dart";

@lazySingleton
class PetRenderer {
  final PetLayout _layout;
  final PetPaintFactory _paints;
  final ShadowLayer _shadow;
  final TailLayer _tail;
  final BodyLayer _body;
  final HeadLayer _head;
  final PatternLayer _pattern;
  final LimbsLayer _limbs;
  final PawDetailsLayer _pawDetails;
  final FaceLayer _face;
  final FxLayer _fx;
  final DirtOverlayLayer _dirt;
  final EarInnerLayer _earInner;
  final AccessoriesLayer _accessories;
  final StateOverlaysLayer _overlays;

  PetRenderer(
    this._layout,
    this._paints,
    this._shadow,
    this._tail,
    this._body,
    this._head,
    this._pattern,
    this._limbs,
    this._pawDetails,
    this._face,
    this._fx,
    this._dirt,
    this._earInner,
    this._accessories,
    this._overlays,
  );

  void paint({required Canvas canvas, required Size size, required PetRenderInput input}) {
    final s = min(size.width, size.height);
    final center = Offset(size.width / 2, size.height / 2);

    final bobDyPx = lerpDouble(6.0, -6.0, input.anim.bob)!;
    final bobDyN = bobDyPx / s;

    final layout = _layout.compute(dna: input.dna, anim: input.anim);
    final paints = _paints.fromDna(input.dna);

    _shadow.paint(
      canvas: canvas,
      size: size,
      center: center,
      scale: s,
      layout: layout,
      paints: paints,
      bobDyN: bobDyN,
    );

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.scale(s, s);
    canvas.translate(0, bobDyN);

    final dna = input.dna;

    _tail.paint(
      canvas: canvas,
      layout: layout,
      paints: paints,
      tailType: dna.morphology.tailType,
      tailLength: dna.morphology.tailLength,
      tailCurl: dna.morphology.tailCurl,
      seed: dna.pattern.seedOffset,
      anim: input.anim,
    );

    _limbs.paintBack(
      canvas: canvas,
      layout: layout,
      paints: paints,
      anim: input.anim,
      pawType: dna.morphology.pawType,
      limbLength: dna.morphology.limbLength,
      limbThickness: dna.morphology.limbThickness,
    );

    _body.paint(
      canvas: canvas,
      layout: layout,
      paints: paints,
      anim: input.anim,
      bodyShape: dna.morphology.bodyShape,
    );

    _head.paint(
      canvas: canvas,
      layout: layout,
      paints: paints,
      anim: input.anim,
      bodyShape: dna.morphology.bodyShape,
      earType: dna.morphology.earType,
      earSize: dna.morphology.earSize,
      earAngle: dna.morphology.earAngle,
    );

    _pattern.paint(canvas: canvas, layout: layout, paints: paints, dna: dna);

    _limbs.paintFront(
      canvas: canvas,
      layout: layout,
      paints: paints,
      anim: input.anim,
      pawType: dna.morphology.pawType,
      limbLength: dna.morphology.limbLength,
      limbThickness: dna.morphology.limbThickness,
    );

    _pawDetails.paintFront(
      canvas: canvas,
      layout: layout,
      paints: paints,
      anim: input.anim,
      dna: dna,
    );

    _pawDetails.paintSeparator(canvas: canvas, layout: layout, paints: paints, dna: dna);

    _accessories.paintPaws(
      canvas: canvas,
      layout: layout,
      paints: paints,
      dna: dna,
      anim: input.anim,
      cosmetics: input.cosmetics,
    );

    _face.paint(canvas: canvas, layout: layout, paints: paints, anim: input.anim, face: dna.face);

    _fx.paint(canvas: canvas, layout: layout, paints: paints, dna: dna);

    _dirt.paint(
      canvas: canvas,
      layout: layout,
      paints: paints,
      dna: dna,
      dirtiness: input.states.dirtiness,
      config: input.config,
    );

    _earInner.paint(canvas: canvas, layout: layout, paints: paints, dna: dna);

    _accessories.paint(
      canvas: canvas,
      layout: layout,
      paints: paints,
      dna: dna,
      anim: input.anim,
      cosmetics: input.cosmetics,
    );

    _overlays.paint(
      canvas: canvas,
      layout: layout,
      paints: paints,
      dna: dna,
      states: input.states,
      anim: input.anim,
      config: input.config,
    );

    canvas.restore();
  }
}
