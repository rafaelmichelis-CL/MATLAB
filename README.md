# Boundary Layer Mesh Calculator

A quick and robust MATLAB script to estimate the **first layer height**, **boundary layer thickness**, and **inflation layer size** for external aerodynamic simulations using boundary layer theory.  
Useful for CFD mesh predesign and boundary layer resolution control.

---

## 💡 Purpose

This tool estimates:

- First cell height for a target **y⁺** value
- Total inflation layer height for a given **growth rate (G)** and **number of layers (N)**
- Boundary layer thickness \( \delta_{99} \)
- Reynolds number for flow characterization

---

## 📦 Features

- 📌 Predefined fluids: **air (15 °C)** and **water (20 °C)**
- 📌 Custom fluid input support
- 🧮 Automatically switches formulas depending on laminar/turbulent regime
- 🧠 Validates all user inputs (prevents invalid entries)
- 📏 Outputs results in **meters** or **millimeters**
- 💬 Provides recommendation if \( y_T < \delta_{99} \)

---

## 🚀 How to Use

Run the script in MATLAB. You'll be prompted step by step for:

1. **Fluid selection**  
   Choose air, water, or enter custom properties for density and viscosity.

2. **Flow setup**  
   Input characteristic velocity and length.

3. **Mesh setup**  
   Enter:
   - Desired \( y⁺ \)
   - Number of layers \( N \)
   - Growth rate \( G \)

4. **Units**  
   Select whether the results should be in meters or millimeters.

5. **Results**  
   The script calculates and displays:
   - Reynolds number
   - First layer height \( yₕ \)
   - Last layer height \( yₓ \)
   - Boundary layer thickness \( \delta_{99} \)
   - Total inflation layer height \( y_T \)

   If \( y_T < \delta_{99} \), a warning is shown suggesting increasing \( G \) and/or \( N \).

---

## 🧠 Behind the Calculations

- **Reynolds number**:
  \[
  Re_L = \frac{\rho \cdot v \cdot L}{\mu}
  \]
- **Skin friction coefficient (empirical)**:
  \[
  c_f = \left(2 \cdot \log_{10}(Re_L) - 6.5\right)^{-2.3}
  \]
- **Friction velocity**:
  \[
  u_τ = \sqrt{\frac{τ_{wall}}{ρ}}, \quad \text{where } τ_{wall} = 0.5 \cdot c_f \cdot ρ \cdot v^2
  \]
- **First layer height**:
  \[
  y_h = \frac{μ \cdot y⁺}{2 \cdot ρ \cdot u_τ}
  \]
- **Boundary layer thickness \( \delta_{99} \)**:  
  Based on empirical formulas depending on whether the flow is laminar or turbulent.

---

## 📂 File Structure

- `SCRIPT_BoundaryLayerCalculator.m` → Main script
- `README.md` → Documentation (this file)

---

## ✅ Requirements

- MATLAB R2018 or newer (tested)
- No toolboxes required

---

## 👤 Author

Rafael Michelis — [GitHub Profile](https://github.com/rafaelmichelis-CL)
