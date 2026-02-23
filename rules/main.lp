% criminal-code — 刑事责任判断规则
% Based on Chinese Criminal Law (中华人民共和国刑法)

% 完全刑事责任能力 (16周岁以上)
criminal_responsible(P) :- person(P), age(P, A), A >= 16, criminal_act(P, _).

% 相对刑事责任能力 (14-16周岁, 仅对严重犯罪负责)
criminal_responsible(P) :- person(P), age(P, A), A >= 14, A < 16,
    criminal_act(P, Act), serious_crime(Act).

% 减轻刑事责任 (14-18周岁)
reduced_liability(P) :- person(P), age(P, A), A >= 14, A < 18, criminal_responsible(P).

% 无刑事责任能力 (14周岁以下)
no_liability(P) :- person(P), age(P, A), A < 14.

% 严重犯罪类型定义
serious_crime(intentional_homicide).
serious_crime(intentional_injury_serious).
serious_crime(rape).
serious_crime(robbery).
serious_crime(drug_trafficking).
serious_crime(arson).
serious_crime(explosion).
serious_crime(poisoning).
