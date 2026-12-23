; ============================================================================
; Function: sub_FFF3557A
; Address:  0xFFF3557A - 0xFFF355BD (size=67 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3581E (sub_FFF357DF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF356AF (sub_FFF356AF) [Code_Near_Call]
;   -> 0xFFF1AB9A (sub_FFF1AB9A) [Code_Near_Call]
; ============================================================================

sub_FFF3557A:
  ; XREF IN: 0xFFF3581E(Code_Near_Call), 0xFFF85E50(Data_Offset)
  FFF3557A  6080              sub     #8, sp
  FFF3557C  FB32E8D50000      mov.l   #byte_D5E8, r3  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF35582  5835              movu.b  [r3], r5
  FFF35584  FB42DE73F8FF      mov.l   #unk_FFF873DE, r4  ; XREF OUT: 0xFFF873DE:unk_FFF873DE
  FFF3558A  6C45              shll    #4, r5
  FFF3558C  FEC545            movu.b  [r5, r4], r5
  FFF3558F  FB227FD40000      mov.l   #byte_D47F, r2  ; XREF OUT: 0x0000D47F:byte_D47F
  FFF35595  6C35              shll    #3, r5
  FFF35597  EF01              mov.l   sp, r1
  FFF35599  4B52              add     r5, r2
  FFF3559B  6683              mov.l   #8, r3
  FFF3559D  7F8F              smovf
  FFF3559F  B88D              movu.w  8+var_2[sp], r5
  FFF355A1  751513            mul     #13h, r5
  FFF355A4  FD748514          div     #14h, r5
  FFF355A8  908D              mov.w   r5, 8+var_2[sp]
  FFF355AA  390501            bsr.w   sub_FFF356AF  ; XREF OUT: 0xFFF356AF:sub_FFF356AF
  FFF355AD  FB324CCAF8FF      mov.l   #unk_FFF8CA4C, r3  ; XREF OUT: 0xFFF8CA4C:unk_FFF8CA4C
  FFF355B3  EF02              mov.l   sp, r2
  FFF355B5  6644              mov.l   #4, r4
  FFF355B7  05E355FE          bsr.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
  FFF355BB  6702              rtsd    #2
