
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

from sklearn.model_selection import train_test_split
from sklearn.preprocessing import StandardScaler, LabelEncoder

from sklearn.linear_model import LinearRegression, LogisticRegression
from sklearn.neighbors import KNeighborsClassifier
from sklearn.tree import DecisionTreeClassifier
from sklearn.cluster import KMeans

from sklearn.metrics import accuracy_score, confusion_matrix, classification_report
from sklearn.metrics import mean_squared_error, mean_absolute_error, r2_score


from pgmpy.models import DiscreteBayesianNetwork
from pgmpy.factors.discrete import TabularCPD
from pgmpy.inference import VariableElimination

!pip install numpy pandas matplotlib seaborn scikit-learn pgmpy ortools
from ortools.sat.python import cp_model



solver = cp_model.CpSolver()
status = solver.Solve(model)
if status == cp_model.OPTIMAL or status == cp_model.FEASIBLE:
    print("Schedule Found:\n")
    for c in courses:
        print(f"C{c} → Slot {solver.Value(slot[c])}")
else:
    print("No solution found.")


#scatter
sns.scatterplot(x=&#39;x&#39;, y=&#39;y&#39;, data=data)
plt.title(&quot;Scatter Plot&quot;)
plt.show()

#bar
categories = [&quot;A&quot;, &quot;B&quot;, &quot;C&quot;, &quot;D&quot;]
values = [10, 20, 15, 30]
plt.bar(categories, values, color=&#39;green&#39;)
plt.xlabel(&quot;Categories&quot;)
plt.ylabel(&quot;Values&quot;)
plt.title(&quot;Bar Chart Example&quot;)
lt.show()

#Converts categories into numbers (e.g., male → 0, female → 1).
le = LabelEncoder()
df[;] = le.fit_transform(df[]) #
print(df[].head())
df = pd.get_dummies(df, columns=[&#39;embarked&#39;], drop_first=True)
print(df.head())

df[[&#39;age&#39;, &#39;fare&#39;]].hist(bins=20, figsize=(8,4))

X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2,
random_state=42)

scaler = StandardScaler()
X_train_scaled = scaler.fit_transform(X_train)
X_test_scaled = scaler.transform(X_test)
model = LogisticRegression()
model.fit(X_train_scaled, y_train)
y_pred = model.predict(X_test_scaled)

accuracy = accuracy_score(y_test, y_pred)
print(f&quot;Model Accuracy: {accuracy:.2f}&quot;)


#kfold
kf = KFold(n_splits=5, shuffle=True, random_state=42)

model = LogisticRegression()

accuracy_scores = []

for train_index, test_index in kf.split(X):
    X_train, X_test = X.iloc[train_index], X.iloc[test_index]
    y_train, y_test = y.iloc[train_index], y.iloc[test_index]

    model.fit(X_train, y_train)

    y_pred = model.predict(X_test)

    acc = accuracy_score(y_test, y_pred)
    accuracy_scores.append(acc)

print("K-Fold CV Average Accuracy:", np.mean(accuracy_scores))

#lov
loo = LeaveOneOut()

model = LogisticRegression()

loo_scores = []

for train_index, test_index in loo.split(X):
    X_train, X_test = X.iloc[train_index], X.iloc[test_index]
    y_train, y_test = y.iloc[train_index], y.iloc[test_index]

    model.fit(X_train, y_train)

    y_pred = model.predict(X_test)

    loo_scores.append(accuracy_score(y_test, y_pred))

print("LOOCV Average Accuracy:", np.mean(loo_scores))
                    
#unsup
wcss_list = []

for i in range(1, 11):
    kmeans = KMeans(n_clusters=i, init='k-means++', random_state=42)
    kmeans.fit(x)
    wcss_list.append(kmeans.inertia_)

plt.plot(range(1, 11), wcss_list)
plt.title('Elbow Method Graph')
plt.xlabel('Number of clusters (k)')
plt.ylabel('WCSS')
plt.show()

# -----------------------------
# 2. Feature Scaling
# -----------------------------
scaler = StandardScaler()
X_scaled = scaler.fit_transform(x)

# -----------------------------
# 3. Train K-Means Model
# -----------------------------
kmeans = KMeans(n_clusters=5, init='k-means++', random_state=42)
y_predict = kmeans.fit_predict(X_scaled)


#
import math

def minimax(depth, node_index, maximizing_player, values, alpha, beta):
    
    if depth == 3:
        return values[node_index]

    if maximizing_player:
        best = -math.inf

        for i in range(2):
            val = minimax(depth + 1, node_index * 2 + i, False, values, alpha, beta)
            best = max(best, val)
            alpha = max(alpha, best)

            if beta <= alpha:
                break

        return best

    else:
        best = math.inf

        for i in range(2):
            val = minimax(depth + 1, node_index * 2 + i, True, values, alpha, beta)
            best = min(best, val)
            beta = min(beta, best)

            if beta <= alpha:
                break

        return best
        
        
#------------------------------
def simulate_markov(initial_state, num_days):
    current_state = initial_state
    sequence = [current_state]

    for _ in range(num_days):
        index = states.index(current_state)
        next_state = np.random.choice(states, p=transition_matrix[index])
        sequence.append(next_state)
        current_state = next_state

    return sequence
    
    
    
#------------------------------
model = DiscreteBayesianNetwork([
    ('Intelligence', 'Grade'),
    ('StudyHours', 'Grade'),
    ('Difficulty', 'Grade'),
    ('Grade', 'Pass')
])

# Priors
cpd_i = TabularCPD('Intelligence', 2, [[0.7], [0.3]])
cpd_s = TabularCPD('StudyHours', 2, [[0.6], [0.4]])
cpd_d = TabularCPD('Difficulty', 2, [[0.4], [0.6]])

# Grade CPD (8 combinations → columns)
cpd_g = TabularCPD(
    variable='Grade',
    variable_card=3,
    values=[
        [0.7,0.5,0.4,0.3,0.4,0.3,0.2,0.1],  # A
        [0.2,0.3,0.4,0.4,0.4,0.4,0.4,0.3],  # B
        [0.1,0.2,0.2,0.3,0.2,0.3,0.4,0.6]   # C
    ],
    evidence=['Intelligence','StudyHours','Difficulty'],
    evidence_card=[2,2,2]
)

# Pass CPD
cpd_p = TabularCPD(
    variable='Pass',
    variable_card=2,
    values=[
        [0.05, 0.20, 0.50],  # No
        [0.95, 0.80, 0.50]   # Yes
    ],
    evidence=['Grade'],
    evidence_card=[3]
)

# Add CPDs
model.add_cpds(cpd_i, cpd_s, cpd_d, cpd_g, cpd_p)

assert model.check_model()

# Inference
infer = VariableElimination(model)

# Query 1
q1 = infer.query(
    variables=['Pass'],
    evidence={'StudyHours':0, 'Difficulty':0}  # 0 = Sufficient, 0 = Hard
)

print("P(Pass | Sufficient, Hard):")
print(q1)


slot = {}
for c in courses:
    slot[c] = model.NewIntVar(0, 2, f"course_{c}")
    
for s in slots:
    model.Add(sum(slot[c] == s for c in courses) <= 4)
