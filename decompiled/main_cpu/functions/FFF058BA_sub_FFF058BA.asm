; ============================================================================
; Function: sub_FFF058BA
; Address:  0xFFF058BA - 0xFFF05910 (size=86 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF05895 (sub_FFF05884) [Code_Near_Call]
;   <- 0xFFF05B0C (sub_FFF05910) [Code_Near_Call]
;   <- 0xFFF05B7F (sub_FFF05B47) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF10BE0 (sub_FFF10BE0) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3EEC4 (sub_FFF3EEC4) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
; ============================================================================

sub_FFF058BA:
  ; XREF IN: 0xFFF05895(Code_Near_Call), 0xFFF05B0C(Code_Near_Call), 0xFFF05B7F(Code_Near_Call)
  FFF058BA  6E67              pushm   r6-r7
  FFF058BC  FB6284020000      mov.l   #byte_284, r6  ; XREF OUT: 0x00000284:byte_284
  FFF058C2  5B11              movu.b  r1, r1
  FFF058C4  EF27              mov.l   r2, r7
  FFF058C6  F86400            mov.b   #0, [r6]
  FFF058C9  6101              cmp     #0, r1
  FFF058CB  202D              beq.b   loc_FFF058F8  ; XREF OUT: 0xFFF058F8:loc_FFF058F8
  FFF058CD  B0E5              movu.b  2[r6], r5
  FFF058CF  6105              cmp     #0, r5
  FFF058D1  2012              beq.b   loc_FFF058E3  ; XREF OUT: 0xFFF058E3:loc_FFF058E3
  FFF058D3  9961              mov.w   8[r6], r1
  FFF058D5  050BB300          bsr.a   sub_FFF10BE0  ; XREF OUT: 0xFFF10BE0:sub_FFF10BE0
  FFF058D9  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF058DF  F057              bset    #7, [r5].b
  FFF058E1  2E17              bra.b   loc_FFF058F8  ; XREF OUT: 0xFFF058F8:loc_FFF058F8
loc_FFF058E3:
  ; XREF IN: 0xFFF058D1(Code_Near_Jump)
  FFF058E3  05519003          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF058E7  052B9103          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF058EB  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF058F1  E16401            mov.l   4[r6], [r4]
  FFF058F4  05D09503          bsr.a   sub_FFF3EEC4  ; XREF OUT: 0xFFF3EEC4:sub_FFF3EEC4
loc_FFF058F8:
  ; XREF IN: 0xFFF058CB(Code_Near_Jump), 0xFFF058E1(Code_Near_Jump)
  FFF058F8  5B77              movu.b  r7, r7
  FFF058FA  6107              cmp     #0, r7
  FFF058FC  17                beq.s   loc_FFF05903  ; XREF OUT: 0xFFF05903:loc_FFF05903
  FFF058FD  6621              mov.l   #2, r1
  FFF058FF  05D10200          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF05903:
  ; XREF IN: 0xFFF058FC(Code_Near_Jump)
  FFF05903  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF05909  F054              bset    #4, [r5].b
  FFF0590B  F056              bset    #6, [r5].b
  FFF0590D  3F6702            rtsd    #8, r6-r7
