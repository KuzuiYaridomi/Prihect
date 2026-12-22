[gd_scene format=3 uid="uid://bpjm6pwr5i2cn"]

[ext_resource type="Script" uid="uid://dt8bduwaj531a" path="res://character_body_3d.gd" id="1_f3sb7"]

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

[sub_resource type="BoxShape3D" id="BoxShape3D_ql73s"]

[sub_resource type="BoxMesh" id="BoxMesh_ql73s"]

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

[node name="RigidBody3D" type="RigidBody3D" parent="." unique_id=1833259828]
transform = Transform3D(-11.407331, 0, 0, 0, 1, 0, 0, 0, -12.359976, -0.10181689, -2.2166162, 0)

[node name="CollisionShape3D" type="CollisionShape3D" parent="RigidBody3D" unique_id=287856475]
shape = SubResource("BoxShape3D_ql73s")

[node name="MeshInstance3D" type="MeshInstance3D" parent="RigidBody3D" unique_id=306398042]
mesh = SubResource("BoxMesh_ql73s")
