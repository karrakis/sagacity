import Layout from "../../../components/Layout";
import ChapterForm from "../../../components/ChapterForm";
import type { StoryListItem } from "../../../types";

type Props = {
  story: Pick<StoryListItem, "id" | "title">;
};

export default function ChaptersNew({ story }: Props) {
  return (
    <Layout>
      <div>
        <nav className="text-sm text-stone-400 mb-6 flex items-center gap-1.5">
          <a href={`/stories/${story.id}`} className="hover:text-stone-600">
            {story.title}
          </a>
          <span>›</span>
          <span className="text-stone-600">New chapter</span>
        </nav>
        <h1 className="text-2xl font-bold mb-6">New Chapter</h1>
        <ChapterForm
          story={story}
          action={`/stories/${story.id}/chapters`}
          method="post"
        />
      </div>
    </Layout>
  );
}
