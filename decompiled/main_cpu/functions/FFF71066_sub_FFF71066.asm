; ============================================================================
; Function: sub_FFF71066
; Address:  0xFFF71066 - 0xFFF71111 (size=171 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF70A02 (sub_FFF70974) [Code_Near_Call]
;   <- 0xFFF70C1A (sub_FFF70B3A) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF703EC (sub_FFF703EC) [Code_Near_Call]
;   -> 0xFFF706AD (sub_FFF706AD) [Code_Near_Call]
;   -> 0xFFF70636 (sub_FFF70636) [Code_Near_Call]
;   -> 0xFFF7030A (sub_FFF7030A) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF71066:
  ; XREF IN: 0xFFF70A02(Code_Near_Call), 0xFFF70C1A(Code_Near_Call)
  FFF71066  6E67              pushm   r6-r7
  FFF71068  6040              sub     #4, sp
  FFF7106A  6614              mov.l   #1, r4
  FFF7106C  EF17              mov.l   r1, r7
  FFF7106E  EF43              mov.l   r4, r3
  FFF71070  6602              mov.l   #0, r2
  FFF71072  75414A            mov.l   #4Ah, r1 ; 'J'
  FFF71075  0577F3FF          bsr.a   sub_FFF703EC  ; XREF OUT: 0xFFF703EC:sub_FFF703EC
  FFF71079  711600            add     #0, r1, r6
  FFF7107C  280A              bge.b   loc_FFF71086  ; XREF OUT: 0xFFF71086:loc_FFF71086
  FFF7107E  FB12008E41C0      mov.l   #-3FBE7200h, r1
  FFF71084  2E6F              bra.b   loc_FFF710F3  ; XREF OUT: 0xFFF710F3:loc_FFF710F3
loc_FFF71086:
  ; XREF IN: 0xFFF7107C(Code_Near_Jump)
  FFF71086  7542FE            mov.l   #-2, r2
  FFF71089  6691              mov.l   #9, r1
  FFF7108B  0522F6FF          bsr.a   sub_FFF706AD  ; XREF OUT: 0xFFF706AD:sub_FFF706AD
  FFF7108F  6101              cmp     #0, r1
  FFF71091  2970              blt.b   loc_FFF71101  ; XREF OUT: 0xFFF71101:loc_FFF71101
  FFF71093  754110            mov.l   #10h, r1
  FFF71096  EF72              mov.l   r7, r2
  FFF71098  059EF5FF          bsr.a   sub_FFF70636  ; XREF OUT: 0xFFF70636:sub_FFF70636
  FFF7109C  711600            add     #0, r1, r6
  FFF7109F  2815              bge.b   loc_FFF710B4  ; XREF OUT: 0xFFF710B4:loc_FFF710B4
  FFF710A1  754310            mov.l   #10h, r3
  FFF710A4  6602              mov.l   #0, r2
  FFF710A6  EF71              mov.l   r7, r1
  FFF710A8  0562F2FF          bsr.a   sub_FFF7030A  ; XREF OUT: 0xFFF7030A:sub_FFF7030A
  FFF710AC  FB1200A041C0      mov.l   #-3FBE6000h, r1
  FFF710B2  2E41              bra.b   loc_FFF710F3  ; XREF OUT: 0xFFF710F3:loc_FFF710F3
loc_FFF710B4:
  ; XREF IN: 0xFFF7109F(Code_Near_Jump)
  FFF710B4  710201            add     #4+var_3, sp, r2
  FFF710B7  6611              mov.l   #1, r1
  FFF710B9  057DF5FF          bsr.a   sub_FFF70636  ; XREF OUT: 0xFFF70636:sub_FFF70636
  FFF710BD  711600            add     #0, r1, r6
  FFF710C0  2815              bge.b   loc_FFF710D5  ; XREF OUT: 0xFFF710D5:loc_FFF710D5
  FFF710C2  754310            mov.l   #10h, r3
  FFF710C5  6602              mov.l   #0, r2
  FFF710C7  EF71              mov.l   r7, r1
  FFF710C9  0541F2FF          bsr.a   sub_FFF7030A  ; XREF OUT: 0xFFF7030A:sub_FFF7030A
  FFF710CD  FB1200AA41C0      mov.l   #-3FBE5600h, r1
  FFF710D3  2E20              bra.b   loc_FFF710F3  ; XREF OUT: 0xFFF710F3:loc_FFF710F3
loc_FFF710D5:
  ; XREF IN: 0xFFF710C0(Code_Near_Jump)
  FFF710D5  EF02              mov.l   sp, r2
  FFF710D7  6611              mov.l   #1, r1
  FFF710D9  055DF5FF          bsr.a   sub_FFF70636  ; XREF OUT: 0xFFF70636:sub_FFF70636
  FFF710DD  711600            add     #0, r1, r6
  FFF710E0  281C              bge.b   loc_FFF710FC  ; XREF OUT: 0xFFF710FC:loc_FFF710FC
  FFF710E2  754310            mov.l   #10h, r3
  FFF710E5  6602              mov.l   #0, r2
  FFF710E7  EF71              mov.l   r7, r1
  FFF710E9  0521F2FF          bsr.a   sub_FFF7030A  ; XREF OUT: 0xFFF7030A:sub_FFF7030A
  FFF710ED  FB1200B241C0      mov.l   #-3FBE4E00h, r1
loc_FFF710F3:
  ; XREF IN: 0xFFF71084(Code_Near_Jump), 0xFFF710B2(Code_Near_Jump), 0xFFF710D3(Code_Near_Jump)
  FFF710F3  0552F1FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF710F7  EF61              mov.l   r6, r1
  FFF710F9  3F6703            rtsd    #0Ch, r6-r7
loc_FFF710FC:
  ; XREF IN: 0xFFF710E0(Code_Near_Jump)
  FFF710FC  6601              mov.l   #0, r1
  FFF710FE  3F6703            rtsd    #0Ch, r6-r7
loc_FFF71101:
  ; XREF IN: 0xFFF71091(Code_Near_Jump)
  FFF71101  FB12009641C0      mov.l   #-3FBE6A00h, r1
  FFF71107  053EF1FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF7110B  FB16FE            mov.l   #-2, r1
  FFF7110E  3F6703            rtsd    #0Ch, r6-r7
