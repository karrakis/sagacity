import Layout from "../../components/Layout";
import StoryForm from "../../components/StoryForm";
import type { StoryListItem } from "../../types";

type Props = {
  story: Pick<StoryListItem, "id" | "title" | "synopsis" | "status">;
};

export default function StoriesEdit({ story }: Props) {
  return (
    <Layout>
      <div className="max-w-xl">
        <h1 className="text-2xl font-bold mb-6">Edit Story</h1>
        <StoryForm
          story={story}
          action={`/stories/${story.id}`}
          method="patch"
        />
      </div>
    </Layout>
  );
}
