package service;

import model.QuestStep;

import java.util.HashMap;
import java.util.Map;

public class QuestService {

    private final Map<String, QuestStep> steps = new HashMap<>();

    public QuestService() {
        initStep();
    }

    private void initStep() {
        // Стартовый шаг
        steps.put("start", new QuestStep(
                // id
                "start",
                // text
                "Ты проснулся и ничего не помнишь.Рядом с собой ты видишь летающую тарелку. Из нее раздаются сигналы, зовущие тебя. Принять вызов НЛО?",
                // option1
                "Принять вызов",
                // option2
                "Отклонить вызов",
                // nextStepId1
                "bridge",
                // nextStepId2
                "lose1"
        ));

        // Второй шаг
        steps.put("bridge", new QuestStep(
                // id
                "bridge",
                // text
                "Ты принял вызов. Поднимешься на мостик к Капитану?",
                // option1
                "Подняться на мостик",
                // option2
                "Отказаться",
                // nextStepId1
                "captain",
                // nextStepId2
                "lose2"
        ));

        // Третий шаг
        steps.put("captain", new QuestStep(
                // id
                "captain",
                // text
                "Ты поднялся на мостик. Ты видишь странное существо, которое спрашивает тебя - Ты кто?",
                // option1
                "Рассказать правду о себе",
                // option2
                "Солгать о себе",
                // nextStepId1
                "captainquestion",
                // nextStepId2
                "lose3"
        ));

        steps.put("captainquestion", new QuestStep(
                // id
                "captainquestion",
                // text
                "Капитан предлагает подвезти тебя до дома и помочь вернуть память.",
                // option1
                "Согласиться",
                // option2
                "Отказаться",
                // nextStepId1
                "win",
                // nextStepId2
                "lose4"
        ));

        steps.put("lose4", new QuestStep(
                // id
                "lose4",
                // text
                "Не хочешь - не надо. Ты остался без памяти в неизвестном тебе месте. Тарелка улетела без тебя.",
                // option1
                null,
                // option2
                null,
                // nextStepId1
                null,
                // nextStepId2
                null
        ));

        // Победа
        steps.put("win", new QuestStep(
                // id
                "win",
                // text
                "Тебя вернули домой. Победа!",
                // option1
                null,
                // option2
                null,
                // nextStepId1
                null,
                // nextStepId2
                null
        ));

        // Поражения lose1
        steps.put("lose1", new QuestStep(
                // id
                "lose1",
                // text
                "Серьезно? История закончилась не начавшись. Поражение!",
                // option1
                null,
                // option2
                null,
                // nextStepId1
                null,
                // nextStepId2
                null
        ));

        // Поражения lose2
        steps.put("lose2", new QuestStep(
                // id
                "lose2",
                // text
                "А зачем тогда принимать вызов?. Поражение!",
                // option1
                null,
                // option2
                null,
                // nextStepId1
                null,
                // nextStepId2
                null
        ));

        // Поражения lose3
        steps.put("lose3", new QuestStep(
                // id
                "lose3",
                // text
                "Они знают о тебе больше, чем ты сам. Теперь не будут помогать тебе. Поражение!",
                // option1
                null,
                // option2
                null,
                // nextStepId1
                null,
                // nextStepId2
                null
        ));


    }

    public QuestStep getStep(String id) {
        return steps.get(id);
    }

    public boolean isFinalStep(String stepId) {
        QuestStep step = steps.get(stepId);
        return step != null && step.getOption1() == null;
    }

}