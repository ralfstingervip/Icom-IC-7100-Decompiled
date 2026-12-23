; ============================================================================
; Function: sub_FFF58FDE
; Address:  0xFFF58FDE - 0xFFF5901C (size=62 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF4C926 (sub_FFF4C909) [Code_Near_Jump]
;   <- 0xFFF52205 (sub_FFF521EF) [Code_Near_Call]
;   <- 0xFFF53224 (sub_FFF53209) [Code_Near_Call]
;   <- 0xFFF5722B (sub_FFF5721B) [Code_Near_Jump]
;   <- 0xFFF574CD (sub_FFF57469) [Code_Near_Call]
;   <- 0xFFF59104 (sub_FFF590E4) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF50768 (sub_FFF50768) [Code_Near_Call]
;   -> 0xFFF59742 (sub_FFF59742) [Code_Near_Call]
;   -> 0xFFF58F53 (sub_FFF58F53) [Code_Near_Call]
; ============================================================================

sub_FFF58FDE:
  ; XREF IN: 0xFFF4C926(Code_Near_Jump), 0xFFF52205(Code_Near_Call), 0xFFF53224(Code_Near_Call), 0xFFF5722B(Code_Near_Jump), 0xFFF574CD(Code_Near_Call), 0xFFF59104(Code_Near_Jump)
  FFF58FDE  6E67              pushm   r6-r7
  FFF58FE0  7100EC            add     #-14h, sp, sp
  FFF58FE3  5F27              movu.w  r2, r7
  FFF58FE5  6605              mov.l   #0, r5
  FFF58FE7  D305              mov.w   r5, 14h+var_14[sp]
  FFF58FE9  8085              mov.b   r5, 14h+var_12[sp]
  FFF58FEB  8105              mov.b   r5, 14h+var_10[sp]
  FFF58FED  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF58FF3  FDC174            shll    #1, r7, r4
  FFF58FF6  4B45              add     r4, r5
  FFF58FF8  D5500104          mov.w   2[r5], 14h+var_C[sp]
  FFF58FFC  EF16              mov.l   r1, r6
  FFF58FFE  A089              mov.l   r1, 14h+var_8[sp]
  FFF59000  EF01              mov.l   sp, r1
  FFF59002  056677FF          bsr.a   sub_FFF50768  ; XREF OUT: 0xFFF50768:sub_FFF50768
  FFF59006  71653D            add     #3Dh, r6, r5 ; '='
  FFF59009  5C52              movu.w  [r5], r2
  FFF5900B  71612A            add     #2Ah, r6, r1 ; '*'
  FFF5900E  393407            bsr.w   sub_FFF59742  ; XREF OUT: 0xFFF59742:sub_FFF59742
  FFF59011  EF71              mov.l   r7, r1
  FFF59013  3940FF            bsr.w   sub_FFF58F53  ; XREF OUT: 0xFFF58F53:sub_FFF58F53
  FFF59016  C7613C            mov.b   r1, 3Ch[r6]
  FFF59019  3F6707            rtsd    #1Ch, r6-r7
