; ============================================================================
; Function: sub_FFF52546
; Address:  0xFFF52546 - 0xFFF52592 (size=76 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF37206 (sub_FFF37194) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF51487 (sub_FFF51487) [Code_Near_Jump]
; ============================================================================

sub_FFF52546:
  ; XREF IN: 0xFFF37206(Code_Near_Call)
  FFF52546  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF5254C  B94D              movu.w  0Ah[r4], r5
  FFF5254E  755587            cmp     #-79h, r5
  FFF52551  2017              beq.b   loc_FFF52568  ; XREF OUT: 0xFFF52568:loc_FFF52568
  FFF52553  755598            cmp     #-68h, r5
  FFF52556  2012              beq.b   loc_FFF52568  ; XREF OUT: 0xFFF52568:loc_FFF52568
  FFF52558  75559D            cmp     #-63h, r5
  FFF5255B  200D              beq.b   loc_FFF52568  ; XREF OUT: 0xFFF52568:loc_FFF52568
  FFF5255D  7555A6            cmp     #-5Ah, r5
  FFF52560  10                beq.s   loc_FFF52568  ; XREF OUT: 0xFFF52568:loc_FFF52568
  FFF52561  75558E            cmp     #-72h, r5
  FFF52564  2020              beq.b   loc_FFF52584  ; XREF OUT: 0xFFF52584:loc_FFF52584
  FFF52566  2E2B              bra.b   loc_FFF52591  ; XREF OUT: 0xFFF52591:loc_FFF52591
loc_FFF52568:
  ; XREF IN: 0xFFF52551(Code_Near_Jump), 0xFFF52556(Code_Near_Jump), 0xFFF5255B(Code_Near_Jump), 0xFFF52560(Code_Near_Jump)
  FFF52568  FB2220340000      mov.l   #byte_3420, r2  ; XREF OUT: 0x00003420:byte_3420
  FFF5256E  5C24              movu.w  [r2], r4
  FFF52570  FB32680D0000      mov.l   #byte_D68, r3  ; XREF OUT: 0x00000D68:byte_D68
  FFF52576  6434              and     #3, r4
  FFF52578  FED435            movu.w  [r4, r3], r5
  FFF5257B  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF52581  C345              mov.b   r5, [r4]
  FFF52583  02                rts
loc_FFF52584:
  ; XREF IN: 0xFFF52564(Code_Near_Jump)
  FFF52584  FB2220340000      mov.l   #byte_3420, r2  ; XREF OUT: 0x00003420:byte_3420
  FFF5258A  5C21              movu.w  [r2], r1
  FFF5258C  6431              and     #3, r1
  FFF5258E  38F9EE            bra.w   sub_FFF51487  ; XREF OUT: 0xFFF51487:sub_FFF51487
loc_FFF52591:
  ; XREF IN: 0xFFF52566(Code_Near_Jump)
  FFF52591  02                rts
