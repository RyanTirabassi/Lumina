import 'package:flutter/material.dart';
class PesquisaDiario extends StatefulWidget {
	const PesquisaDiario({super.key});
	@override
	PesquisaDiarioState createState() => PesquisaDiarioState();
}
class PesquisaDiarioState extends State<PesquisaDiario> {
	@override
	Widget build(BuildContext context) {
		return Scaffold(
			body: SafeArea(
				child: Container(
					constraints: const BoxConstraints.expand(),
					color: Color(0xFFFFFFFF),
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							Expanded(
								child: Container(
									decoration: BoxDecoration(
										borderRadius: BorderRadius.only(
											topLeft: Radius.circular(10),
											topRight: Radius.circular(10),
										),
									),
									width: double.infinity,
									height: double.infinity,
									child: SingleChildScrollView(
										child: Column(
											crossAxisAlignment: CrossAxisAlignment.start,
											children: [
											],
										)
									),
								),
							),
						],
					),
				),
			),
		);
	}
}