; ============================================================================
; Function: sub_FFF3747D
; Address:  0xFFF3747D - 0xFFF374C2 (size=69 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23A4C (sub_FFF23A32) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF36F7A (sub_FFF36F7A) [Code_Near_Call]
; ============================================================================

sub_FFF3747D:
  ; XREF IN: 0xFFF23A4C(Code_Near_Call)
  FFF3747D  6E68              pushm   r6-r8
  FFF3747F  FBF2AC070000      mov.l   #byte_7AC, r15  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37485  58F5              movu.b  [r15], r5
  FFF37487  FB8204FEF7FF      mov.l   #unk_FFF7FE04, r8  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF3748D  751530            mul     #30h, r5 ; '0'
  FFF37490  FF2685            add     r8, r5, r6
  FFF37493  AAED              mov.l   2Ch[r6], r5
  FFF37495  6607              mov.l   #0, r7
  FFF37497  6105              cmp     #0, r5
  FFF37499  2024              beq.b   loc_FFF374BD  ; XREF OUT: 0xFFF374BD:loc_FFF374BD
  FFF3749B  B06B              movu.b  1[r6], r3
  FFF3749D  5B12              movu.b  r1, r2
  FFF3749F  59F102            movu.b  2[r15], r1
  FFF374A2  39D8FA            bsr.w   sub_FFF36F7A  ; XREF OUT: 0xFFF36F7A:sub_FFF36F7A
  FFF374A5  7551FF            cmp     #-1, r1
  FFF374A8  2015              beq.b   loc_FFF374BD  ; XREF OUT: 0xFFF374BD:loc_FFF374BD
  FFF374AA  AAEC              mov.l   2Ch[r6], r4
  FFF374AC  4B14              add     r1, r4
  FFF374AE  5845              movu.b  [r4], r5
  FFF374B0  751530            mul     #30h, r5 ; '0'
  FFF374B3  4B85              add     r8, r5
  FFF374B5  F5571C            btst    #7, 1Ch[r5].b
  FFF374B8  FCDB52            scgeu.l r5
  FFF374BB  EF57              mov.l   r5, r7
loc_FFF374BD:
  ; XREF IN: 0xFFF37499(Code_Near_Jump), 0xFFF374A8(Code_Near_Jump)
  FFF374BD  5B71              movu.b  r7, r1
  FFF374BF  3F6803            rtsd    #0Ch, r6-r8
