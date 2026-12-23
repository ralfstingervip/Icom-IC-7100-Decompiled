; ============================================================================
; Function: sub_FFF64871
; Address:  0xFFF64871 - 0xFFF648A2 (size=49 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64713 (sub_FFF646A8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF62870 (sub_FFF62870) [Code_Near_Call]
; ============================================================================

sub_FFF64871:
  ; XREF IN: 0xFFF64713(Code_Near_Call)
  FFF64871  6E68              pushm   r6-r8
  FFF64873  EF16              mov.l   r1, r6
  FFF64875  EC11              mov.l   [r1], r1
  FFF64877  EF38              mov.l   r3, r8
  FFF64879  EF27              mov.l   r2, r7
  FFF6487B  7501FF            cmp     #-1, r1
  FFF6487E  2012              beq.b   loc_FFF64890  ; XREF OUT: 0xFFF64890:loc_FFF64890
  FFF64880  6602              mov.l   #0, r2
  FFF64882  39EEDF            bsr.w   sub_FFF62870  ; XREF OUT: 0xFFF62870:sub_FFF62870
  FFF64885  C371              mov.b   r1, [r7]
  FFF64887  F866FF            mov.l   #-1, [r6]
  FFF6488A  CC75              mov.b   [r7], r5
  FFF6488C  6105              cmp     #0, r5
  FFF6488E  210E              bne.b   loc_FFF6489C  ; XREF OUT: 0xFFF6489C:loc_FFF6489C
loc_FFF64890:
  ; XREF IN: 0xFFF6487E(Code_Near_Jump)
  FFF64890  FB42BE180100      mov.l   #byte_118BE, r4  ; XREF OUT: 0x000118BE:byte_118BE
  FFF64896  F84402            mov.b   #2, [r4]
  FFF64899  3F6803            rtsd    #0Ch, r6-r8
loc_FFF6489C:
  ; XREF IN: 0xFFF6488E(Code_Near_Jump)
  FFF6489C  F88401            mov.b   #1, [r8]
  FFF6489F  3F6803            rtsd    #0Ch, r6-r8
