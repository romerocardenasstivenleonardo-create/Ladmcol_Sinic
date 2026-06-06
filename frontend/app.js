const API_URL = "http://127.0.0.1:8000/api";

let currentType = null;
let currentEditId = null;

// Inicializar mapa
const map = L.map('map').setView([4.87, -74.20], 13);
L.tileLayer('https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}{r}.png', {
    attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OSM</a>'
}).addTo(map);

// ============================================
// PESTAÑAS PRINCIPALES (API / APRENDE)
// ============================================
document.querySelectorAll('.tab-principal').forEach(btn => {
    btn.addEventListener('click', () => {
        const seccionId = btn.getAttribute('data-seccion');
        
        document.querySelectorAll('.seccion').forEach(sec => sec.classList.remove('active'));
        document.getElementById(`seccion-${seccionId}`).classList.add('active');
        
        document.querySelectorAll('.tab-principal').forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        
        if (seccionId === 'api') {
            setTimeout(() => map.invalidateSize(), 100);
        }
    });
});

// ============================================
// PESTAÑAS DE LA API (CRUDs)
// ============================================
document.querySelectorAll('.tab-btn').forEach(btn => {
    btn.addEventListener('click', () => {
        const tabId = btn.getAttribute('data-tab');
        
        document.querySelectorAll('#seccion-api .tab-content').forEach(content => {
            content.classList.remove('active');
        });
        document.getElementById(tabId).classList.add('active');
        
        document.querySelectorAll('#seccion-api .tab-btn').forEach(b => {
            b.classList.remove('active');
        });
        btn.classList.add('active');
        
        if (tabId === 'mapa') {
            setTimeout(() => map.invalidateSize(), 100);
        }
    });
});

// ============================================
// PESTAÑAS DE APRENDE (SINIC / UML)
// ============================================
document.querySelectorAll('.tab-aprende').forEach(btn => {
    btn.addEventListener('click', () => {
        const tabId = btn.getAttribute('data-tab-aprende');
        
        document.querySelectorAll('.tab-aprende-content').forEach(content => {
            content.classList.remove('active');
        });
        document.getElementById(tabId).classList.add('active');
        
        document.querySelectorAll('.tab-aprende').forEach(b => {
            b.classList.remove('active');
        });
        btn.classList.add('active');
    });
});

// ============================================
// FUNCIONES CRUD
// ============================================
function loadData(endpoint, tableId, columns) {
    fetch(`${API_URL}/${endpoint}`)
        .then(res => res.json())
        .then(data => {
            const table = $(`#${tableId}`).DataTable();
            table.clear();
            data.forEach(item => {
                const row = columns.map(col => item[col] !== undefined ? item[col] : '');
                const actions = `<button class="action-btn edit-btn" onclick="editItem('${endpoint}', ${item.id})">✏️</button>
                                 <button class="action-btn delete-btn" onclick="deleteItem('${endpoint}', ${item.id})">🗑️</button>`;
                row.push(actions);
                table.row.add(row);
            });
            table.draw();
        })
        .catch(err => console.error('Error cargando datos:', err));
}

$(document).ready(() => {
    $('#tabla-admin').DataTable();
    $('#tabla-espacial').DataTable();
    $('#tabla-interesados').DataTable();
    $('#tabla-topografia').DataTable();
    $('#tabla-cartografia').DataTable();
    
    loadData('unidades-administrativas', 'tabla-admin', ['id', 'codigo', 'nombre', 'tipo', 'nivel']);
    loadData('unidades-espaciales', 'tabla-espacial', ['id', 'folio_matricula', 'codigo_predial', 'direccion', 'area_terreno']);
    loadData('interesados', 'tabla-interesados', ['id', 'numero_documento', 'primer_nombre', 'email', 'telefono']);
    loadData('topografia', 'tabla-topografia', ['id', 'unidad_espacial_id', 'tipo_levantamiento', 'tecnica_medicion', 'fecha_levantamiento']);
    loadData('cartografia', 'tabla-cartografia', ['id', 'unidad_espacial_id', 'tipo_mapa', 'escala', 'fecha_creacion']);
});

function showModal(type) {
    currentType = type;
    currentEditId = null;
    document.getElementById('modal-title').innerText = `➕ Nuevo ${getTitle(type)}`;
    document.getElementById('modal-fields').innerHTML = getFields(type);
    document.getElementById('modal').style.display = 'flex';
}

function getTitle(type) {
    const titles = { admin: 'Unidad Administrativa', espacial: 'Unidad Espacial', interesado: 'Interesado', topografia: 'Topografía', cartografia: 'Cartografía' };
    return titles[type] || '';
}

function getFields(type) {
    const fields = {
        admin: `<label>Código:</label><input name="codigo" required>
                <label>Nombre:</label><input name="nombre" required>
                <label>Tipo:</label><input name="tipo">
                <label>Nivel:</label><input name="nivel" type="number">`,
        espacial: `<label>Folio Matrícula:</label><input name="folio_matricula">
                   <label>Código Predial:</label><input name="codigo_predial">
                   <label>Dirección:</label><input name="direccion">
                   <label>Área Terreno:</label><input name="area_terreno" type="number">`,
        interesado: `<label>Tipo Documento:</label><input name="tipo_documento">
                     <label>Número Documento:</label><input name="numero_documento" required>
                     <label>Primer Nombre:</label><input name="primer_nombre">
                     <label>Primer Apellido:</label><input name="primer_apellido">
                     <label>Email:</label><input name="email" type="email">
                     <label>Teléfono:</label><input name="telefono">`,
        topografia: `<label>Unidad Espacial ID:</label><input name="unidad_espacial_id" type="number" required>
                     <label>Tipo Levantamiento:</label><input name="tipo_levantamiento">
                     <label>Técnica Medición:</label><input name="tecnica_medicion">
                     <label>Fecha:</label><input name="fecha_levantamiento" type="date">`,
        cartografia: `<label>Unidad Espacial ID:</label><input name="unidad_espacial_id" type="number" required>
                      <label>Tipo Mapa:</label><input name="tipo_mapa">
                      <label>Escala:</label><input name="escala" type="number">
                      <label>Fecha Creación:</label><input name="fecha_creacion" type="date">`
    };
    return fields[type] || '';
}

document.getElementById('modal-form').addEventListener('submit', async (e) => {
    e.preventDefault();
    const formData = new FormData(e.target);
    const data = {};
    formData.forEach((v, k) => data[k] = v);
    
    const endpoint = getEndpoint(currentType);
    const url = currentEditId ? `${API_URL}/${endpoint}/${currentEditId}` : `${API_URL}/${endpoint}`;
    const method = currentEditId ? 'PUT' : 'POST';
    
    try {
        await fetch(url, { method, headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(data) });
        document.getElementById('modal').style.display = 'none';
        location.reload();
    } catch (err) {
        console.error('Error guardando:', err);
        alert('Error al guardar. Asegúrate que el backend esté corriendo.');
    }
});

function getEndpoint(type) {
    const endpoints = { admin: 'unidades-administrativas', espacial: 'unidades-espaciales', interesado: 'interesados', topografia: 'topografia', cartografia: 'cartografia' };
    return endpoints[type];
}

async function editItem(endpoint, id) {
    try {
        const res = await fetch(`${API_URL}/${endpoint}/${id}`);
        const item = await res.json();
        const typeMap = { 'unidades-administrativas': 'admin', 'unidades-espaciales': 'espacial', 'interesados': 'interesado', 'topografia': 'topografia', 'cartografia': 'cartografia' };
        currentType = typeMap[endpoint];
        currentEditId = id;
        document.getElementById('modal-title').innerText = `✏️ Editar ${getTitle(currentType)}`;
        document.getElementById('modal-fields').innerHTML = getFields(currentType);
        document.getElementById('modal').style.display = 'flex';
        setTimeout(() => {
            Object.keys(item).forEach(key => {
                const input = document.querySelector(`[name="${key}"]`);
                if (input) input.value = item[key];
            });
        }, 100);
    } catch (err) {
        console.error('Error editando:', err);
    }
}

async function deleteItem(endpoint, id) {
    if (confirm('¿Eliminar este registro?')) {
        try {
            await fetch(`${API_URL}/${endpoint}/${id}`, { method: 'DELETE' });
            location.reload();
        } catch (err) {
            console.error('Error eliminando:', err);
            alert('Error al eliminar. Asegúrate que el backend esté corriendo.');
        }
    }
}

document.querySelector('.close').onclick = () => document.getElementById('modal').style.display = 'none';
window.onclick = (e) => { if (e.target === document.getElementById('modal')) document.getElementById('modal').style.display = 'none'; };

// Cargar GeoJSON en el mapa
fetch(`${API_URL}/unidades-espaciales/geojson`)
    .then(res => res.json())
    .then(data => {
        L.geoJSON(data, {
            style: { color: '#ff7800', weight: 2, opacity: 0.65 },
            onEachFeature: (f, l) => l.bindPopup(`<b>Folio:</b> ${f.properties.folio_matricula}<br><b>Dirección:</b> ${f.properties.direccion}<br><b>Área:</b> ${f.properties.area_terreno} m²`)
        }).addTo(map);
    })
    .catch(err => console.error('Error cargando GeoJSON:', err));