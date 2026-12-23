; ============================================================================
; Function: sub_FFF488FE
; Address:  0xFFF488FE - 0xFFF48918 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF315E3 (sub_FFF315A4) [Code_Near_Call]
; ============================================================================

sub_FFF488FE:
  ; XREF IN: 0xFFF315E3(Code_Near_Call)
  FFF488FE  FB42100B0000      mov.l   #byte_B10, r4  ; XREF OUT: 0x00000B10:byte_B10
  FFF48904  B0CD              movu.b  3[r4], r5
  FFF48906  755532            cmp     #32h, r5 ; '2'
  FFF48909  16                beq.s   loc_FFF4890F  ; XREF OUT: 0xFFF4890F:loc_FFF4890F
  FFF4890A  755533            cmp     #33h, r5 ; '3'
  FFF4890D  15                beq.s   loc_FFF48912  ; XREF OUT: 0xFFF48912:loc_FFF48912
  FFF4890E  0F                bra.s   loc_FFF48915  ; XREF OUT: 0xFFF48915:loc_FFF48915
loc_FFF4890F:
  ; XREF IN: 0xFFF48909(Code_Near_Jump)
  FFF4890F  6621              mov.l   #2, r1
  FFF48911  02                rts
loc_FFF48912:
  ; XREF IN: 0xFFF4890D(Code_Near_Jump)
  FFF48912  6631              mov.l   #3, r1
  FFF48914  02                rts
loc_FFF48915:
  ; XREF IN: 0xFFF4890E(Code_Near_Jump)
  FFF48915  6611              mov.l   #1, r1
  FFF48917  02                rts
