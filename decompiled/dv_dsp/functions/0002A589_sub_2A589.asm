; ============================================================================
; Function: sub_2A589
; Address:  0x0002A589 - 0x0002A629 (size=160 bytes, chunks=1)
; Callers (3):
;   <- 0x0002A545 (sub_2A509) [Code_Near_Call]
;   <- 0x0002A562 (sub_2A509) [Code_Near_Call]
;   <- 0x0002A57F (sub_2A509) [Code_Near_Call]
; ============================================================================

sub_2A589:
  ; XREF IN: 0x0002A545(Code_Near_Call), 0x0002A562(Code_Near_Call), 0x0002A57F(Code_Near_Call)
  0002A589  3876              psh     T3, T2
  0002A58B  50D5              pshboth XAR5
  0002A58D  50E5              pshboth XAR6
  0002A58F  50F5              pshboth XAR7
  0002A591  4EFB              aadd    #-5, SP
  0002A593  EC01DE            amar    *AR0, XAR5
  0002A596  EC21FE            amar    *AR1, XAR7
  0002A599  760016E8          mov     #16h, AR6
  0002A59D  A6F3              mov     *AR7(short(#1)), T2
  0002A59F  C406              mov     T0, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  0002A5A1  C504              mov     T1, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002A5A3  CA02              mov     AR2, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  0002A5A5  CB00              mov     AR3, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002A5A7  3D09              || mov #0, AR1
  0002A5A9  C908              mov     AR1, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002A5AB  3C12              mov     #1, AC2
  0002A5AD  10A50B            sfts    AC2, #11
  0002A5B0  4212              sub     #1, AC2
  0002A5B2  A906              mov     ST1_55, AR1  ; XREF OUT: 0x00000006:MMR_ST1_55
  0002A5B4  160169            mov     #16h, BRC0
  0002A5B7  0E001B            rptb    loc_2A5D7  ; XREF OUT: 0x0002A5D7:loc_2A5D7
  0002A5BA  5F80              || nop_16
  0002A5BC  7D07FF66          and     #7FFh, T2, T2
  0002A5C0  A004              mov     ST0_55, AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002A5C2  2C60              xor     T2, AC0
  0002A5C4  100A80            bcnt    AC0, AC2, TC1, T0
  0002A5C7  129841            cmp     AR1 >= T0, TC2
  0002A5CA  5060              sftl    T2, #1
  0002A5CC  9EF5              xccpart !TC2
  0002A5CE  EC1668            btst    @0Bh, T2, TC1
  0002A5D1  7F047566          xor     #475h, T2, T2
  0002A5D5  9EE9              xccpart TC1 & !TC2
loc_2A5D7:
  ; XREF IN: 0x0002A5B7(Data_Informational)
  0002A5D7  421E              sub     #1, AR6
  0002A5D9  9EF5              xccpart !TC2
  0002A5DB  2260              mov     T2, AC0
  0002A5DD  EBE108            mov     AC0, dbl(*AR7)
  0002A5E0  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  0002A5E2  052E26            || bcc loc_2A60B, AR6 < #0  ; XREF OUT: 0x0002A60B:loc_2A60B
  0002A5E5  DB0066            xor     IER0, T2, T2  ; XREF OUT: 0x00000000:MMR_IER0
  0002A5E8  5390              || mov AR1, hi(AC0)
  0002A5EA  7B00015E          add     #1, AR6, T1
  0002A5EE  2361              || mov T2, AC1
  0002A5F0  2A01              or      AC0, AC1
  0002A5F2  7C00165E          sub     #16h, AR6, T1
  0002A5F6  5D15              || sfts AC1, T1, AC0
  0002A5F8  5C95              sfts    AC1, T1, AC2
  0002A5FA  EDA108            mov     dbl(*AR5), AC0
  0002A5FD  2D02              || xor AC0, AC2
  0002A5FF  EBE118            mov     AC1, dbl(*AR7)
  0002A602  2D20              || xor AC2, AC0
  0002A604  EBA108            mov     AC0, dbl(*AR5)
  0002A607  3D19              || mov #1, AR1
  0002A609  C908              mov     AR1, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
loc_2A60B:
  ; XREF IN: 0x0002A5E2(Code_Near_Jump)
  0002A60B  A408              mov     ST3_55, T0  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002A60D  EC31BE7FFFFF      amar    *(#7FFFFFh), XAR3  ; XREF OUT: 0x00FFFFFE
  0002A613  EDA118            mov     dbl(*AR5), AC1
  0002A616  90B0              mov     XAR3, AC0
  0002A618  2810              and     AC1, AC0
  0002A61A  EBA108            mov     AC0, dbl(*AR5)
  0002A61D  4E05              aadd    #5, SP
  0002A61F  50F4              popboth XAR7
  0002A621  50E4              popboth XAR6
  0002A623  50D4              popboth XAR5
  0002A625  3A76              pop     T3, T2
  0002A627  4804              ret
