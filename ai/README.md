# App Life Vision Model

Este directorio documenta el flujo de entrenamiento y actualización del modelo ligero utilizado en la app para detección de alimentos y estimación de porciones.

## Flujo sugerido

1. **Preparar dataset multiángulo**: al menos 3 vistas por platillo (cenital, 45°, lateral) + referencia física (mano, moneda, plato).
2. **Anotar componentes**: usar formatos COCO/Label Studio con clases mexicanas y marcas LATAM; incluir polígonos para porciones.
3. **Entrenar modelo**:
   - Clasificación base: MobileNetV3 Small distilada.
   - Segmentación: SegFormer-B0 con post-procesamiento geométrico.
   - Quantization aware training para on-device.
4. **Exportar**: generar artefactos TFLite INT8 + metadata JSON con mapeo de clases, heurísticas de volumen y reglas de mezcla.
5. **Validar métricas**: accuracy ≥ 90% en top-1, MAE porción ≤ 15%, latencia < 1.2s en hardware objetivo.
6. **Actualizar seeds**: sincronizar nuevos alimentos con `assets/data/foods_latam_seed.json` y ejecutar benchmark de regresión.

## Archivos clave

- `train_food_model.py`: script placeholder para orquestar el entrenamiento (integra framework externo).
- `notebooks/food_model_training.ipynb`: experimento de referencia para prototipos y distillation (pendiente de ejecución).
- `configs/`: sugerido para guardar configuraciones por dataset/región (crear según necesidad).

## Próximos pasos

- Integrar pipeline real (TensorFlow Lite Model Maker o PyTorch + Edge Impulse).
- Automatizar evaluación con dataset de validación LATAM.
- Versionar modelos en almacenamiento cifrado y firmar artefactos antes de distribuirlos.
