; ============================================================================
; Function: sub_FFF714F7
; Address:  0xFFF714F7 - 0xFFF71556 (size=95 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF719C6 (sub_FFF718BC) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF70973 (sub_FFF70973) [Code_Near_Call]
;   -> 0xFFF703EC (sub_FFF703EC) [Code_Near_Call]
;   -> 0xFFF71164 (sub_FFF71164) [Code_Near_Call]
;   -> 0xFFF715D5 (sub_FFF715D5) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF714F7:
  ; XREF IN: 0xFFF719C6(Code_Near_Call)
  FFF714F7  6E68              pushm   r6-r8
  FFF714F9  FB42EA880000      mov.l   #byte_88EA, r4  ; XREF OUT: 0x000088EA:byte_88EA
  FFF714FF  5B11              movu.b  r1, r1
  FFF71501  FED145            movu.w  [r1, r4], r5
  FFF71504  754780            mov.l   #-80h, r7
  FFF71507  4F52              mul     r5, r2
  FFF71509  EF28              mov.l   r2, r8
loc_FFF7150B:
  ; XREF IN: 0xFFF7153F(Code_Near_Jump)
  FFF7150B  EF81              mov.l   r8, r1
  FFF7150D  0566F4FF          bsr.a   sub_FFF70973  ; XREF OUT: 0xFFF70973:sub_FFF70973
  FFF71511  6614              mov.l   #1, r4
  FFF71513  EF12              mov.l   r1, r2
  FFF71515  EF43              mov.l   r4, r3
  FFF71517  754158            mov.l   #58h, r1 ; 'X'
  FFF7151A  05D2EEFF          bsr.a   sub_FFF703EC  ; XREF OUT: 0xFFF703EC:sub_FFF703EC
  FFF7151E  6101              cmp     #0, r1
  FFF71520  2831              bge.b   loc_FFF71551  ; XREF OUT: 0xFFF71551:loc_FFF71551
  FFF71522  3942FC            bsr.w   sub_FFF71164  ; XREF OUT: 0xFFF71164:sub_FFF71164
  FFF71525  39B000            bsr.w   sub_FFF715D5  ; XREF OUT: 0xFFF715D5:sub_FFF715D5
  FFF71528  EF16              mov.l   r1, r6
  FFF7152A  6101              cmp     #0, r1
  FFF7152C  2811              bge.b   loc_FFF7153D  ; XREF OUT: 0xFFF7153D:loc_FFF7153D
  FFF7152E  FB12003744C0      mov.l   #-3FBBC900h, r1
  FFF71534  0511EDFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF71538  EF61              mov.l   r6, r1
  FFF7153A  3F6803            rtsd    #0Ch, r6-r8
loc_FFF7153D:
  ; XREF IN: 0xFFF7152C(Code_Near_Jump)
  FFF7153D  6017              sub     #1, r7
  FFF7153F  21CC              bne.b   loc_FFF7150B  ; XREF OUT: 0xFFF7150B:loc_FFF7150B
  FFF71541  FB12003C44C0      mov.l   #-3FBBC400h, r1
  FFF71547  05FEECFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF7154B  FB16FE            mov.l   #-2, r1
  FFF7154E  3F6803            rtsd    #0Ch, r6-r8
loc_FFF71551:
  ; XREF IN: 0xFFF71520(Code_Near_Jump)
  FFF71551  6601              mov.l   #0, r1
  FFF71553  3F6803            rtsd    #0Ch, r6-r8
