; ============================================================================
; Function: sub_FFF2C44B
; Address:  0xFFF2C44B - 0xFFF2C498 (size=77 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1FBCB (sub_FFF1FBCB) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF2CBE2 (sub_FFF2CBE2) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
;   -> 0xFFF2CAB4 (sub_FFF2CAB4) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF2C44B:
  ; XREF IN: 0xFFF1FBCB(Code_Near_Call)
  FFF2C44B  FB521E340000      mov.l   #byte_341E, r5  ; XREF OUT: 0x0000341E:byte_341E
  FFF2C451  5C51              movu.w  [r5], r1
  FFF2C453  75517B            cmp     #7Bh, r1 ; '{'
  FFF2C456  16                beq.s   loc_FFF2C45C  ; XREF OUT: 0xFFF2C45C:loc_FFF2C45C
  FFF2C457  75517E            cmp     #7Eh, r1 ; '~'
  FFF2C45A  210F              bne.b   loc_FFF2C469  ; XREF OUT: 0xFFF2C469:loc_FFF2C469
loc_FFF2C45C:
  ; XREF IN: 0xFFF2C456(Code_Near_Jump)
  FFF2C45C  FB2252B10000      mov.l   #byte_B152, r2  ; XREF OUT: 0x0000B152:byte_B152
  FFF2C462  398007            bsr.w   sub_FFF2CBE2  ; XREF OUT: 0xFFF2CBE2:sub_FFF2CBE2
  FFF2C465  040AFB00          bra.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF2C469:
  ; XREF IN: 0xFFF2C45A(Code_Near_Jump)
  FFF2C469  7551AC            cmp     #-54h, r1
  FFF2C46C  200F              beq.b   loc_FFF2C47B  ; XREF OUT: 0xFFF2C47B:loc_FFF2C47B
  FFF2C46E  7551AD            cmp     #-53h, r1
  FFF2C471  12                beq.s   loc_FFF2C47B  ; XREF OUT: 0xFFF2C47B:loc_FFF2C47B
  FFF2C472  7551AE            cmp     #-52h, r1
  FFF2C475  16                beq.s   loc_FFF2C47B  ; XREF OUT: 0xFFF2C47B:loc_FFF2C47B
  FFF2C476  7551AF            cmp     #-51h, r1
  FFF2C479  211E              bne.b   loc_FFF2C497  ; XREF OUT: 0xFFF2C497:loc_FFF2C497
loc_FFF2C47B:
  ; XREF IN: 0xFFF2C46C(Code_Near_Jump), 0xFFF2C471(Code_Near_Jump), 0xFFF2C475(Code_Near_Jump)
  FFF2C47B  FB5252B10000      mov.l   #byte_B152, r5  ; XREF OUT: 0x0000B152:byte_B152
  FFF2C481  5851              movu.b  [r5], r1
  FFF2C483  393106            bsr.w   sub_FFF2CAB4  ; XREF OUT: 0xFFF2CAB4:sub_FFF2CAB4
loc_FFF2C486:
  ; XREF IN: 0xFFF2C495(Code_Near_Jump)
  FFF2C486  05E9FA00          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF2C48A  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2C490  B94D              movu.w  0Ah[r4], r5
  FFF2C492  75556D            cmp     #6Dh, r5 ; 'm'
  FFF2C495  21F1              bne.b   loc_FFF2C486  ; XREF OUT: 0xFFF2C486:loc_FFF2C486
loc_FFF2C497:
  ; XREF IN: 0xFFF2C479(Code_Near_Jump)
  FFF2C497  02                rts
