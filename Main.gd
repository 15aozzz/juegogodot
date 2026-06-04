extends Spatial

func _ready():
	make_floor()
	make_pillar(Vector3(-8, 0, -8), Color(0.86, 0.16, 0.16))
	make_pillar(Vector3(8, 0, -8), Color(0.16, 0.5, 0.86))
	make_pillar(Vector3(0, 0, 8), Color(0.96, 0.86, 0.16))



func make_floor():
	var st = SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	st.add_vertex(Vector3(-50, 0, -50))
	st.add_vertex(Vector3(50, 0, -50))
	st.add_vertex(Vector3(50, 0, 50))
	st.add_vertex(Vector3(-50, 0, -50))
	st.add_vertex(Vector3(50, 0, 50))
	st.add_vertex(Vector3(-50, 0, 50))
	st.generate_normals()

	var mat = SpatialMaterial.new()
	mat.albedo_color = Color(0.15, 0.45, 0.15)
	mat.roughness = 0.9

	var mi = MeshInstance.new()
	mi.mesh = st.commit()
	mi.material_override = mat
	$Suelo.add_child(mi)

func make_pillar(pos: Vector3, color: Color):
	var st = SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)

	var hx = 0.3
	var hy = 1.5
	var hz = 0.3

	st.add_vertex(Vector3(-hx, -hy, hz) + pos)
	st.add_vertex(Vector3(hx, -hy, hz) + pos)
	st.add_vertex(Vector3(hx, hy, hz) + pos)
	st.add_vertex(Vector3(-hx, -hy, hz) + pos)
	st.add_vertex(Vector3(hx, hy, hz) + pos)
	st.add_vertex(Vector3(-hx, hy, hz) + pos)

	st.add_vertex(Vector3(hx, -hy, -hz) + pos)
	st.add_vertex(Vector3(-hx, -hy, -hz) + pos)
	st.add_vertex(Vector3(-hx, hy, -hz) + pos)
	st.add_vertex(Vector3(hx, -hy, -hz) + pos)
	st.add_vertex(Vector3(-hx, hy, -hz) + pos)
	st.add_vertex(Vector3(hx, hy, -hz) + pos)

	st.add_vertex(Vector3(-hx, -hy, -hz) + pos)
	st.add_vertex(Vector3(-hx, -hy, hz) + pos)
	st.add_vertex(Vector3(-hx, hy, hz) + pos)
	st.add_vertex(Vector3(-hx, -hy, -hz) + pos)
	st.add_vertex(Vector3(-hx, hy, hz) + pos)
	st.add_vertex(Vector3(-hx, hy, -hz) + pos)

	st.add_vertex(Vector3(hx, -hy, hz) + pos)
	st.add_vertex(Vector3(hx, -hy, -hz) + pos)
	st.add_vertex(Vector3(hx, hy, -hz) + pos)
	st.add_vertex(Vector3(hx, -hy, hz) + pos)
	st.add_vertex(Vector3(hx, hy, -hz) + pos)
	st.add_vertex(Vector3(hx, hy, hz) + pos)

	st.add_vertex(Vector3(-hx, hy, hz) + pos)
	st.add_vertex(Vector3(hx, hy, hz) + pos)
	st.add_vertex(Vector3(hx, hy, -hz) + pos)
	st.add_vertex(Vector3(-hx, hy, hz) + pos)
	st.add_vertex(Vector3(hx, hy, -hz) + pos)
	st.add_vertex(Vector3(-hx, hy, -hz) + pos)

	st.add_vertex(Vector3(-hx, -hy, -hz) + pos)
	st.add_vertex(Vector3(hx, -hy, -hz) + pos)
	st.add_vertex(Vector3(hx, -hy, hz) + pos)
	st.add_vertex(Vector3(-hx, -hy, -hz) + pos)
	st.add_vertex(Vector3(hx, -hy, hz) + pos)
	st.add_vertex(Vector3(-hx, -hy, hz) + pos)

	st.generate_normals()

	var mat = SpatialMaterial.new()
	mat.albedo_color = color
	mat.roughness = 0.6

	var mi = MeshInstance.new()
	mi.mesh = st.commit()
	mi.material_override = mat
	add_child(mi)
