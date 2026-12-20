import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/config/go_router/route_configuration.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/extensions/media_query_extension.dart';
import 'package:exam_app/core/storage/token_storage.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/core/theme/app_text_theme.dart';
import 'package:exam_app/features/home/subjects/presentation/cubit/subjects_event.dart';
import 'package:exam_app/features/home/subjects/presentation/cubit/subjects_state.dart';
import 'package:exam_app/features/home/subjects/presentation/cubit/subjects_view_model.dart';
import 'package:exam_app/features/home/subjects/presentation/widgets/subject_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class HomeView extends StatefulWidget {

  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final TextEditingController searchController = TextEditingController();
  @override
void dispose() {
  searchController.dispose();
  super.dispose();
}
  @override
  Widget build(BuildContext context) {
    return BlocProvider<SubjectsViewModel>(
      create: (context) => getIt<SubjectsViewModel>()..doEvent(GetAllSubjectsEvent()),
      child: Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title:  Text(
          AppStrings.survey,
          style: AppTextTheme.headline1.copyWith(
            color: AppColors.txBlueColor,
          ),
          ),
        backgroundColor: AppColors.txWhiteColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: searchController,
              onChanged: (value) {
                setState(() {
                  
                });
              },
              decoration: InputDecoration(
                hintText: AppStrings.search,
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.txGreyColor,
                  ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: const BorderSide(
                    color: AppColors.txGreyColor,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: const BorderSide(
                    color: AppColors.txGreyColor,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: const BorderSide(
                    color: AppColors.txBlueColor,
                  ),
                ),

              ),
            ),

            SizedBox(height: context.screenHeight * 0.04),
            Text(
              AppStrings.browseBySubject,
              style: AppTextTheme.headline2
            ),
            SizedBox(height: context.screenHeight * 0.02),
            Expanded(
              child: BlocBuilder<SubjectsViewModel,SubjectsState>(
                builder: (context, state) {
                  final subjectsState = state.subjectsState;
                   if (subjectsState.isLoading) {
                     return const Center(
                     child: CircularProgressIndicator(
                      color: AppColors.primaryColor,
                     ),
                     );
                   }
                   if (subjectsState.errMsg != null) {
                     return Center(
                     child: Text(subjectsState.errMsg!),
                     );
                     }
              
                     final subjects = subjectsState.data?.subjects ?? [];
                     final filteredSubjects = subjects.where((subject) {
                       final subjectName = subject.name?.toLowerCase() ?? '';
                       final searchText = searchController.text.trim().toLowerCase();

                        return subjectName.contains(searchText);
                      }).toList();
              
                   if (subjects.isEmpty) {
                     return const Center(
                     child: Text(AppStrings.subjectError),
                     );
                    }
              
                    return ListView.builder(
                      itemCount: filteredSubjects.length,
                      itemBuilder:(context, index) {
                        final subject = filteredSubjects[index];
                        return SubjectItem(
                          image: subject.image,
                          title: subject.name??'',
                          onTap: () {
                           context.push(
                             AppRoutes.exams,
                             extra: {
                               AppStrings.subjectId: subject.id,
                               AppStrings.subjectName: subject.name,
                               AppStrings.subjectImage: subject.image,
                              },
                             );
                           },
                        );
                      } ,
                      );
                },
                ),
            )
          ],
        ),
      ),


    ),
      );
  }
}
