[gd_scene format=3 uid="uid://bpjm6pwr5i2cn"]

[ext_resource type="Script" uid="uid://dt8bduwaj531a" path="res://character_body_3d.gd" id="1_f3sb7"]
[ext_resource type="PackedScene" uid="uid://sh8p2deg76pt" path="res://choc.tscn" id="2_fj7yv"]

[sub_resource type="ProceduralSkyMaterial" id="ProceduralSkyMaterial_f3sb7"]
sky_horizon_color = Color(0.66224277, 0.6717428, 0.6867428, 1)
ground_horizon_color = Color(0.66224277, 0.6717428, 0.6867428, 1)

[sub_resource type="Sky" id="Sky_fj7yv"]
sky_material = SubResource("ProceduralSkyMaterial_f3sb7")

[sub_resource type="Environment" id="Environment_tlwt5"]
background_mode = 2
sky = SubResource("Sky_fj7yv")

[sub_resource type="CapsuleShape3D" id="CapsuleShape3D_ql73s"]

[sub_resource type="CapsuleMesh" id="CapsuleMesh_ql73s"]

[sub_resource type="StandardMaterial3D" id="StandardMaterial3D_ql73s"]
albedo_color = Color(1, 0, 0, 1)

[sub_resource type="BoxShape3D" id="BoxShape3D_oeq8l"]
size = Vector3(4.8771973, 0.18847656, 0.5123291)

[node name="World" type="Node3D" unique_id=1845485603]

[node name="WorldEnvironment" type="WorldEnvironment" parent="." unique_id=1804754358]
environment = SubResource("Environment_tlwt5")

[node name="DirectionalLight3D" type="DirectionalLight3D" parent="." unique_id=1924954764]
transform = Transform3D(-0.8660254, -0.43301278, 0.25, 0, 0.49999997, 0.86602545, -0.50000006, 0.75, -0.43301266, 0, 0, 0)
shadow_enabled = true

[node name="CharacterBody3D" type="CharacterBody3D" parent="." unique_id=1405015882]
script = ExtResource("1_f3sb7")

[node name="CollisionShape3D" type="CollisionShape3D" parent="CharacterBody3D" unique_id=887863023]
shape = SubResource("CapsuleShape3D_ql73s")

[node name="MeshInstance3D" type="MeshInstance3D" parent="CharacterBody3D" unique_id=1507871052]
mesh = SubResource("CapsuleMesh_ql73s")

[node name="camera mount" type="Node3D" parent="CharacterBody3D" unique_id=603678244]

[node name="Camera3D" type="Camera3D" parent="CharacterBody3D/camera mount" unique_id=1823772148]
transform = Transform3D(1, 0, 0, 0, 0.87659264, 0.48123318, 0, -0.48123318, 0.87659264, -0.010205865, 1.9894319, 1.7970271)

[node name="CSGBox3D2" type="CSGBox3D" parent="." unique_id=710988587]
transform = Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0.031067967, -1.8490727, -5.1154275)
use_collision = true
size = Vector3(4.840332, 1, 3.533081)

[node name="Level" type="Node3D" parent="." unique_id=1810976265]

[node name="CSGBox3D" type="CSGBox3D" parent="Level" unique_id=1640107845]
transform = Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0.031067967, -1.8490727, -0.019298077)
use_collision = true
size = Vector3(4.840332, 1, 3.533081)

[node name="CSGBox3D3" type="CSGBox3D" parent="Level" unique_id=399032763]
transform = Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0.031067967, -1.8490727, -9.938533)
use_collision = true
size = Vector3(4.840332, 1, 3.533081)

[node name="CSGBox3D4" type="CSGBox3D" parent="Level" unique_id=1591818882]
transform = Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0.031067967, -1.0200851, -15.21285)
use_collision = true
size = Vector3(4.840332, 1, 3.533081)

[node name="CSGBox3D" type="CSGBox3D" parent="." unique_id=1442101048]
transform = Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0.1220541, -1.2223587, -5.124036)
size = Vector3(4.847412, 0.2109375, 0.5202637)
material = SubResource("StandardMaterial3D_ql73s")

[node name="Area3D" type="Area3D" parent="CSGBox3D" unique_id=860564404]

[node name="CollisionShape3D" type="CollisionShape3D" parent="CSGBox3D/Area3D" unique_id=264998344]
transform = Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, -0.010773182, 0.0051703453, 0.002746582)
shape = SubResource("BoxShape3D_oeq8l")

[node name="choc" parent="." unique_id=1832095994 instance=ExtResource("2_fj7yv")]
transform = Transform3D(-0.026627656, 0, -0.9996454, 0, 1, 0, 0.9996454, 0, -0.026627656, 0, -1.1001195, -9.447093)

[connection signal="body_entered" from="CSGBox3D/Area3D" to="CharacterBody3D" method="_on_area_3d_body_entered"]
[connection signal="body_entered" from="choc" to="CharacterBody3D" method="_on_choc_body_entered"]
