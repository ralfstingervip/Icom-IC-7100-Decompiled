; ============================================================================
; Function: sub_FFF480C4
; Address:  0xFFF480C4 - 0xFFF48109 (size=69 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF47E39 (sub_FFF47E18) [Code_Near_Call]
;   <- 0xFFF47EC4 (sub_FFF47EA3) [Code_Near_Call]
;   <- 0xFFF47F4B (sub_FFF47F2A) [Code_Near_Call]
;   <- 0xFFF47FBB (sub_FFF47FB5) [Code_Near_Call]
;   <- 0xFFF48D3D (sub_FFF48D34) [Code_Near_Call]
;   <- 0xFFF48E0F (sub_FFF48E07) [Code_Near_Call]
;   <- 0xFFF4901F (sub_FFF49014) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4995F (sub_FFF4995F) [Code_Near_Call]
; ============================================================================

sub_FFF480C4:
  ; XREF IN: 0xFFF47E39(Code_Near_Call), 0xFFF47EC4(Code_Near_Call), 0xFFF47F4B(Code_Near_Call), 0xFFF47FBB(Code_Near_Call), 0xFFF48D3D(Code_Near_Call), 0xFFF48E0F(Code_Near_Call), 0xFFF4901F(Code_Near_Call)
  FFF480C4  6E67              pushm   r6-r7
  FFF480C6  6040              sub     #4, sp
  FFF480C8  6606              mov.l   #0, r6
  FFF480CA  EF63              mov.l   r6, r3
  FFF480CC  6617              mov.l   #1, r7
  FFF480CE  711401            add     #1, r1, r4
  FFF480D1  5B22              movu.b  r2, r2
loc_FFF480D3:
  ; XREF IN: 0xFFF48100(Code_Near_Jump)
  FFF480D3  4723              cmp     r2, r3
  FFF480D5  282F              bge.b   loc_FFF48104  ; XREF OUT: 0xFFF48104:loc_FFF48104
  FFF480D7  5845              movu.b  [r4], r5
  FFF480D9  61D5              cmp     #0Dh, r5
  FFF480DB  2027              beq.b   loc_FFF48102  ; XREF OUT: 0xFFF48102:loc_FFF48102
  FFF480DD  75552A            cmp     #2Ah, r5 ; '*'
  FFF480E0  2118              bne.b   loc_FFF480F8  ; XREF OUT: 0xFFF480F8:loc_FFF480F8
  FFF480E2  EF02              mov.l   sp, r2
  FFF480E4  714101            add     #1, r4, r1
  FFF480E7  6613              mov.l   #1, r3
  FFF480E9  397618            bsr.w   sub_FFF4995F  ; XREF OUT: 0xFFF4995F:sub_FFF4995F
  FFF480EC  6101              cmp     #0, r1
  FFF480EE  2116              bne.b   loc_FFF48104  ; XREF OUT: 0xFFF48104:loc_FFF48104
  FFF480F0  5B66              movu.b  r6, r6
  FFF480F2  4406              cmp     4+var_4[sp], r6
  FFF480F4  200E              beq.b   loc_FFF48102  ; XREF OUT: 0xFFF48102:loc_FFF48102
  FFF480F6  2E0E              bra.b   loc_FFF48104  ; XREF OUT: 0xFFF48104:loc_FFF48104
loc_FFF480F8:
  ; XREF IN: 0xFFF480E0(Code_Near_Jump)
  FFF480F8  FD3845            movu.b  [r4+], r5
  FFF480FB  6213              add     #1, r3
  FFF480FD  FC3756            xor     r5, r6
  FFF48100  2ED3              bra.b   loc_FFF480D3  ; XREF OUT: 0xFFF480D3:loc_FFF480D3
loc_FFF48102:
  ; XREF IN: 0xFFF480DB(Code_Near_Jump), 0xFFF480F4(Code_Near_Jump)
  FFF48102  6607              mov.l   #0, r7
loc_FFF48104:
  ; XREF IN: 0xFFF480D5(Code_Near_Jump), 0xFFF480EE(Code_Near_Jump), 0xFFF480F6(Code_Near_Jump)
  FFF48104  EF71              mov.l   r7, r1
  FFF48106  3F6703            rtsd    #0Ch, r6-r7
