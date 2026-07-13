import Layout from "../../components/Layout";
import StoryForm from "../../components/StoryForm";

export default function StoriesNew() {
  return (
    <Layout>
      <div className="max-w-xl">
        <h1 className="text-2xl font-bold mb-6">New Story</h1>
        <StoryForm action="/stories" method="post" />
      </div>
    </Layout>
  );
}
