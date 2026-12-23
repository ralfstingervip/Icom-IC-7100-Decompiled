; ============================================================================
; Function: sub_FFF16207
; Address:  0xFFF16207 - 0xFFF1623B (size=52 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF16253 (sub_FFF1623B) [Code_Near_Call]
;   <- 0xFFF162A5 (sub_FFF1623B) [Code_Near_Call]
;   <- 0xFFF16340 (sub_FFF1632A) [Code_Near_Call]
;   <- 0xFFF16397 (sub_FFF1632A) [Code_Near_Call]
; ============================================================================

sub_FFF16207:
  ; XREF IN: 0xFFF16253(Code_Near_Call), 0xFFF162A5(Code_Near_Call), 0xFFF16340(Code_Near_Call), 0xFFF16397(Code_Near_Call)
  FFF16207  FBF250050000      mov.l   #byte_550, r15  ; XREF OUT: 0x00000550:byte_550
  FFF1620D  59F4A1            movu.b  0A1h[r15], r4
  FFF16210  6601              mov.l   #0, r1
  FFF16212  61B4              cmp     #0Bh, r4
  FFF16214  2824              bge.b   loc_FFF16238  ; XREF OUT: 0xFFF16238:loc_FFF16238
  FFF16216  EF45              mov.l   r4, r5
  FFF16218  751560            mul     #60h, r5 ; '`'
  FFF1621B  6603              mov.l   #0, r3
  FFF1621D  59F2A3            movu.b  0A3h[r15], r2
  FFF16220  2E11              bra.b   loc_FFF16231  ; XREF OUT: 0xFFF16231:loc_FFF16231
loc_FFF16222:
  ; XREF IN: 0xFFF16233(Code_Near_Jump)
  FFF16222  FB42FCEAF7FF      mov.l   #unk_FFF7EAFC, r4  ; XREF OUT: 0xFFF7EAFC:unk_FFF7EAFC
  FFF16228  4B54              add     r5, r4
  FFF1622A  6285              add     #8, r5
  FFF1622C  494101            add     1[r4], r1
  FFF1622F  6213              add     #1, r3
loc_FFF16231:
  ; XREF IN: 0xFFF16220(Code_Near_Jump)
  FFF16231  4723              cmp     r2, r3
  FFF16233  29EF              blt.b   loc_FFF16222  ; XREF OUT: 0xFFF16222:loc_FFF16222
  FFF16235  49F1A6            add     0A6h[r15], r1
loc_FFF16238:
  ; XREF IN: 0xFFF16214(Code_Near_Jump)
  FFF16238  5B11              movu.b  r1, r1
  FFF1623A  02                rts
