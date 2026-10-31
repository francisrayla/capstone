import SettingsScreen from "@/components/settings/SettingsScreen";
import EvaluationVisibilityCard from "../EvaluationVisibilityCard";

export default function Page() {
  return (
    <SettingsScreen role="coordinator">
      <EvaluationVisibilityCard />
    </SettingsScreen>
  );
}
