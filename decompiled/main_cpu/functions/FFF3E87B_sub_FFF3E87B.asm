; ============================================================================
; Function: sub_FFF3E87B
; Address:  0xFFF3E87B - 0xFFF3E8B1 (size=54 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3E362 (sub_FFF3CBB6) [Code_Near_Call]
;   <- 0xFFF3E647 (sub_FFF3E55A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Jump]
; ============================================================================

sub_FFF3E87B:
  ; XREF IN: 0xFFF3E362(Code_Near_Call), 0xFFF3E647(Code_Near_Call)
  FFF3E87B  6E67              pushm   r6-r7
  FFF3E87D  5B16              movu.b  r1, r6
  FFF3E87F  FB52F9D90000      mov.l   #byte_D9F9, r5  ; XREF OUT: 0x0000D9F9:byte_D9F9
  FFF3E885  EF27              mov.l   r2, r7
  FFF3E887  4456              cmp     [r5], r6
  FFF3E889  210F              bne.b   loc_FFF3E898  ; XREF OUT: 0xFFF3E898:loc_FFF3E898
  FFF3E88B  EF72              mov.l   r7, r2
  FFF3E88D  FB12E8D90000      mov.l   #byte_D9E8, r1  ; XREF OUT: 0x0000D9E8:byte_D9E8
  FFF3E893  754311            mov.l   #11h, r3
  FFF3E896  7F8F              smovf
loc_FFF3E898:
  ; XREF IN: 0xFFF3E889(Code_Near_Jump)
  FFF3E898  6601              mov.l   #0, r1
  FFF3E89A  EF65              mov.l   r6, r5
  FFF3E89C  751511            mul     #11h, r5
  FFF3E89F  73112DB500        add     #0B52Dh, r1, r1
  FFF3E8A4  4B51              add     r5, r1
  FFF3E8A6  754311            mov.l   #11h, r3
  FFF3E8A9  EF72              mov.l   r7, r2
  FFF3E8AB  6F67              popm    r6-r7
  FFF3E8AD  04A08CFD          bra.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
