import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "package:temo_one/domain/pet/entity/pet_dna.dart";
import "../anim/pet_anim_params.dart";
import "../face/cheeks_painter.dart";
import "../face/eye_painter.dart";
import "../face/mouth_painter.dart";
import "../face/muzzle_painter.dart";
import "../face/nose_painter.dart";
import "../layout/pet_layout.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class FaceLayer {
  final MuzzlePainter _muzzle;
  final EyePainter _eyes;
  final NosePainter _nose;
  final MouthPainter _mouth;
  final CheeksPainter _cheeks;

  FaceLayer(this._muzzle, this._eyes, this._nose, this._mouth, this._cheeks);

  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetAnimParams anim,
    required PetFaceDna face,
  }) {
    _muzzle.paint(canvas: canvas, layout: layout, paints: paints, face: face);
    _eyes.paint(canvas: canvas, layout: layout, paints: paints, anim: anim, face: face);
    _nose.paint(canvas: canvas, layout: layout, paints: paints, face: face);
    _mouth.paint(canvas: canvas, layout: layout, paints: paints, face: face);
    _cheeks.paint(canvas: canvas, layout: layout, paints: paints, face: face);
  }
}
