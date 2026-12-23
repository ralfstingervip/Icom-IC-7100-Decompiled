; ============================================================================
; Function: sub_FFF71164
; Address:  0xFFF71164 - 0xFFF711A1 (size=61 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF70F71 (sub_FFF70EF6) [Code_Near_Call]
;   <- 0xFFF71228 (sub_FFF711A1) [Code_Near_Call]
;   <- 0xFFF712CD (sub_FFF712B7) [Code_Near_Call]
;   <- 0xFFF712DB (sub_FFF712B7) [Code_Near_Call]
;   <- 0xFFF7132D (sub_FFF71302) [Code_Near_Call]
;   <- 0xFFF7134E (sub_FFF71349) [Code_Near_Call]
;   <- 0xFFF7135C (sub_FFF71349) [Code_Near_Call]
;   <- 0xFFF71401 (sub_FFF71378) [Code_Near_Call]
;   <- 0xFFF714BA (sub_FFF71491) [Code_Near_Call]
;   <- 0xFFF714D1 (sub_FFF71491) [Code_Near_Call]
;   <- 0xFFF71522 (sub_FFF714F7) [Code_Near_Call]
;   <- 0xFFF715B2 (sub_FFF715A6) [Code_Near_Call]
;   <- 0xFFF715B9 (sub_FFF715A6) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF703EC (sub_FFF703EC) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF71164:
  ; XREF IN: 0xFFF70F71(Code_Near_Call), 0xFFF71228(Code_Near_Call), 0xFFF712CD(Code_Near_Call), 0xFFF712DB(Code_Near_Call), 0xFFF7132D(Code_Near_Call), 0xFFF7134E(Code_Near_Call), 0xFFF7135C(Code_Near_Call), 0xFFF71401(Code_Near_Call), ... (+5)
  FFF71164  6E67              pushm   r6-r7
  FFF71166  FB62AC2B0100      mov.l   #byte_12BAC, r6  ; XREF OUT: 0x00012BAC:byte_12BAC
  FFF7116C  754780            mov.l   #-80h, r7
loc_FFF7116F:
  ; XREF IN: 0xFFF7118A(Code_Near_Jump)
  FFF7116F  6614              mov.l   #1, r4
  FFF71171  6623              mov.l   #2, r3
  FFF71173  6602              mov.l   #0, r2
  FFF71175  75414D            mov.l   #4Dh, r1 ; 'M'
  FFF71178  0574F2FF          bsr.a   sub_FFF703EC  ; XREF OUT: 0xFFF703EC:sub_FFF703EC
  FFF7117C  6101              cmp     #0, r1
  FFF7117E  290A              blt.b   loc_FFF71188  ; XREF OUT: 0xFFF71188:loc_FFF71188
  FFF71180  5865              movu.b  [r6], r5
  FFF71182  6445              and     #4, r5
  FFF71184  6145              cmp     #4, r5
  FFF71186  2116              bne.b   loc_FFF7119C  ; XREF OUT: 0xFFF7119C:loc_FFF7119C
loc_FFF71188:
  ; XREF IN: 0xFFF7117E(Code_Near_Jump)
  FFF71188  6017              sub     #1, r7
  FFF7118A  21E5              bne.b   loc_FFF7116F  ; XREF OUT: 0xFFF7116F:loc_FFF7116F
  FFF7118C  FB12002242C0      mov.l   #-3FBDDE00h, r1
  FFF71192  05B3F0FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF71196  FB16F9            mov.l   #-7, r1
  FFF71199  3F6702            rtsd    #8, r6-r7
loc_FFF7119C:
  ; XREF IN: 0xFFF71186(Code_Near_Jump)
  FFF7119C  6601              mov.l   #0, r1
  FFF7119E  3F6702            rtsd    #8, r6-r7
