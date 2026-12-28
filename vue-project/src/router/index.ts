import { createRouter, createWebHistory } from 'vue-router'
import HomeView from '../views/HomeView.vue'
import User from '../views/User.vue'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path: '/',
      name: 'home',
      component: HomeView,
    },
    {
      path: '/user',
      component: User,
      children: [
        //   {
        //     path: '/',
        //     name: 'user_list',
        //     component: UserList
        //   },
        //   {
        //     path: 'new',
        //     name: 'user_new',
        //     component: UserNew
        //   },
        //   {
        //     path: ':email',
        //     name: 'user_update',
        //     props: (route) => { return { email: route.params.email } },
        //     component: UserUpdate
        //   }
      ]
    },

    {
      path: '/about',
      name: 'about',
      // route level code-splitting
      // this generates a separate chunk (About.[hash].js) for this route
      // which is lazy-loaded when the route is visited.
      component: () => import('../views/AboutView.vue'),
    },
  ],
})

export default router
