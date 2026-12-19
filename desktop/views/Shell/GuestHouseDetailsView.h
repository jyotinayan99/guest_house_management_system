#pragma once
#include "AddCabDetailsView.h"
#include "AddRestaurantView.h"
#include "AddPlacesView.h"
#include "AddMessView.h"

using namespace System;
using namespace System::ComponentModel;
using namespace System::Collections;
using namespace System::Windows::Forms;
using namespace System::Data;
using namespace System::Drawing;

namespace GuestHouseManagement {

	/// <summary>
	/// Summary for GuestHouseDetailsView
	/// </summary>
	public ref class GuestHouseDetailsView : public System::Windows::Forms::UserControl
	{
	public:
		Panel ^pnl;
		Panel ^pn2;
		Panel ^pn3;
		Panel ^pn4;
		Panel ^pn5;
		GuestHouseDetailsView(Panel ^testpanel1, Panel ^testpanel2, Panel ^testpanel3, Panel ^testpanel4, Panel ^testpanel5)
		{
			InitializeComponent();
			pnl = testpanel1;
			pn2 = testpanel2;
			pn3 = testpanel3;
			pn4 = testpanel4;
			pn5 = testpanel5;
			//
			//TODO: Add the constructor code here
			//
		}

	protected:
		/// <summary>
		/// Clean up any resources being used.
		/// </summary>
		~GuestHouseDetailsView()
		{
			if (components)
			{
				delete components;
			}
		}

	protected:

	private: System::Windows::Forms::Panel^  panel1;

	private:
	internal:
	private:
	internal:

	private:
		/// <summary>
		/// Required designer variable.
		/// </summary>
		System::ComponentModel::Container ^components;

#pragma region Windows Form Designer generated code
		/// <summary>
		/// Required method for Designer support - do not modify
		/// the contents of this method with the code editor.
		/// </summary>
		void InitializeComponent(void)
		{
			this->panel1 = (gcnew System::Windows::Forms::Panel());
			this->SuspendLayout();
			//
			// panel1
			//
			this->panel1->Location = System::Drawing::Point(23, 92);
			this->panel1->Margin = System::Windows::Forms::Padding(2);
			this->panel1->Name = L"panel1";
			this->panel1->Size = System::Drawing::Size(670, 325);
			this->panel1->TabIndex = 71;
			//
			// GuestHouseDetailsView
			//
			this->AutoScaleMode = System::Windows::Forms::AutoScaleMode::Inherit;
			this->Controls->Add(this->panel1);
			this->Location = System::Drawing::Point(31, 111);
			this->Margin = System::Windows::Forms::Padding(2);
			this->Name = L"GuestHouseDetailsView";
			this->Size = System::Drawing::Size(746, 434);
			this->Load += gcnew System::EventHandler(this, &GuestHouseDetailsView::OnUserControlGuestHouseDetailsLoad);
			this->MouseEnter += gcnew System::EventHandler(this, &GuestHouseDetailsView::OnMymousenter);
			this->ResumeLayout(false);

		}
#pragma endregion
	private: System::Void OnBtnCreateClick(System::Object^  sender, System::EventArgs^  e) {
				 panel1->Controls->Clear();
				 //panel1->Controls->Add(gcnew AddCabDetailsView);
			 }
	private: System::Void OnButton2Click(System::Object^  sender, System::EventArgs^  e) {
				 panel1->Controls->Clear();
				 //panel1->Controls->Add(gcnew AddPlacesView);
			 }
	private: System::Void OnButton1Click(System::Object^  sender, System::EventArgs^  e) {
				 panel1->Controls->Clear();
				 //panel1->Controls->Add(gcnew AddRestaurantView);
			 }

	private: System::Void OnButton4Click(System::Object^  sender, System::EventArgs^  e) {
				 panel1->Controls->Clear();
				//panel1->Controls->Add(gcnew AddMessView);
			 }
	private: System::Void OnUserControlGuestHouseDetailsLoad(System::Object^  sender, System::EventArgs^  e) {
				 //(gcnew AddCabDetailsView(panel1,panel2,panel3,panel4,panel5));
			 }

	private: System::Void OnMymousenter(System::Object^  sender, System::EventArgs^  e) {
				 pnl->Size = System::Drawing::Size(173, 44);
				 pn2->Size = System::Drawing::Size(173, 44);
				 pn3->Size = System::Drawing::Size(173, 44);
				 pn4->Size = System::Drawing::Size(173, 44);
				 pn5->Size = System::Drawing::Size(173, 44);

			 }
};
}
