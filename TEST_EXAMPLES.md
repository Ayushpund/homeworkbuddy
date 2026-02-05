# Quick Test Examples for Problem Solver

## Test Cases

### 1. Simple Algebra
**Problem**: `Solve for x: 2x + 5 = 15`

**Expected Hint**: "Think about isolating x. What operation would you use to move the 5 to the other side of the equation?"

**Expected Solution**:
- Step 1: Subtract 5 from both sides: 2x = 10
- Step 2: Divide both sides by 2: x = 5
- Final Answer: x = 5

---

### 2. Quadratic Equation
**Problem**: `Solve: x² - 5x + 6 = 0`

**Expected Hint**: "This is a quadratic equation. Can you factor it into two binomials? Look for two numbers that multiply to 6 and add to -5."

**Expected Solution**:
- Step 1: Factor the equation: (x - 2)(x - 3) = 0
- Step 2: Set each factor to zero: x - 2 = 0 or x - 3 = 0
- Step 3: Solve for x: x = 2 or x = 3
- Final Answer: x = 2 or x = 3

---

### 3. Fractions
**Problem**: `Simplify: (3/4) + (2/3)`

**Expected Hint**: "To add fractions, you need a common denominator. What's the least common multiple of 4 and 3?"

**Expected Solution**:
- Step 1: Find LCD of 4 and 3: LCD = 12
- Step 2: Convert fractions: (9/12) + (8/12)
- Step 3: Add numerators: 17/12
- Final Answer: 17/12 or 1 5/12

---

### 4. Geometry
**Problem**: `Find the area of a circle with radius 5 cm`

**Expected Hint**: "Remember the formula for the area of a circle involves π and the radius squared. What's the formula?"

**Expected Solution**:
- Step 1: Recall formula: A = πr²
- Step 2: Substitute r = 5: A = π(5)²
- Step 3: Calculate: A = 25π
- Final Answer: 25π cm² ≈ 78.54 cm²

---

### 5. Word Problem
**Problem**: `A train travels 120 km in 2 hours. What is its average speed?`

**Expected Hint**: "Speed is calculated as distance divided by time. What formula would you use?"

**Expected Solution**:
- Step 1: Identify formula: Speed = Distance ÷ Time
- Step 2: Substitute values: Speed = 120 km ÷ 2 hours
- Step 3: Calculate: Speed = 60 km/h
- Final Answer: 60 km/h

---

## Testing Checklist

- [ ] Camera capture works on device
- [ ] Gallery selection works
- [ ] Text input accepts problem
- [ ] Hint provides guidance without answer
- [ ] Solution shows step-by-step breakdown
- [ ] Final answer is clearly highlighted
- [ ] Error handling works for invalid inputs
- [ ] Loading states display correctly
- [ ] Animations are smooth
- [ ] Reset button clears state

---

## Image Testing Tips

For testing image capture:

1. **Write problems clearly** on white paper with dark ink
2. **Good lighting** - avoid shadows
3. **Straight angle** - hold phone parallel to paper
4. **Focus** - ensure text is sharp
5. **Minimal background** - crop to just the problem

### Sample Problems to Write:

```
1. 5x + 3 = 18

2. √16 + √9 = ?

3. (2x + 3)(x - 1) = 0

4. Find the perimeter of a rectangle 
   with length 8 cm and width 5 cm

5. If y = 2x + 1, find y when x = 3
```

---

## API Response Validation

The Gemini API should return JSON in this format:

```json
{
  "problem": "Solve for x: 2x + 5 = 15",
  "hint": "Think about isolating x...",
  "steps": [
    "Step 1: Subtract 5 from both sides: 2x = 10",
    "Step 2: Divide both sides by 2: x = 5"
  ],
  "finalAnswer": "x = 5",
  "explanation": "We used inverse operations to isolate the variable"
}
```

---

## Performance Benchmarks

- **Image Analysis**: < 3 seconds
- **Hint Generation**: < 2 seconds
- **Solution Generation**: < 4 seconds
- **UI Response**: Instant (< 100ms)

---

**Note**: First API call may take longer due to cold start. Subsequent calls should be faster.
