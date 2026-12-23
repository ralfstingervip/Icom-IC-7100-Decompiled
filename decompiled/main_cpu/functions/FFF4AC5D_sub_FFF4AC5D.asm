; ============================================================================
; Function: sub_FFF4AC5D
; Address:  0xFFF4AC5D - 0xFFF4ACA0 (size=67 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF46186 (sub_FFF46159) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4ACA0 (sub_FFF4ACA0) [Code_Near_Call]
;   -> 0xFFF46C1A (sub_FFF46C1A) [Code_Near_Jump]
; ============================================================================

sub_FFF4AC5D:
  ; XREF IN: 0xFFF46186(Code_Near_Call)
  FFF4AC5D  FB52A3E10000      mov.l   #byte_E1A3, r5  ; XREF OUT: 0x0000E1A3:byte_E1A3
  FFF4AC63  F450              btst    #0, [r5].b
  FFF4AC65  2038              beq.b   loc_FFF4AC9D  ; XREF OUT: 0xFFF4AC9D:loc_FFF4AC9D
  FFF4AC67  F058              bclr    #0, [r5].b
  FFF4AC69  FB52780C0000      mov.l   #byte_C78, r5  ; XREF OUT: 0x00000C78:byte_C78
  FFF4AC6F  EC51              mov.l   [r5], r1
  FFF4AC71  6602              mov.l   #0, r2
  FFF4AC73  392D00            bsr.w   sub_FFF4ACA0  ; XREF OUT: 0xFFF4ACA0:sub_FFF4ACA0
  FFF4AC76  FB527C0C0000      mov.l   #byte_C7C, r5  ; XREF OUT: 0x00000C7C:byte_C7C
  FFF4AC7C  EC51              mov.l   [r5], r1
  FFF4AC7E  6612              mov.l   #1, r2
  FFF4AC80  392000            bsr.w   sub_FFF4ACA0  ; XREF OUT: 0xFFF4ACA0:sub_FFF4ACA0
  FFF4AC83  FB52800C0000      mov.l   #byte_C80, r5  ; XREF OUT: 0x00000C80:byte_C80
  FFF4AC89  EC51              mov.l   [r5], r1
  FFF4AC8B  6622              mov.l   #2, r2
  FFF4AC8D  391300            bsr.w   sub_FFF4ACA0  ; XREF OUT: 0xFFF4ACA0:sub_FFF4ACA0
  FFF4AC90  FB52840C0000      mov.l   #byte_C84, r5  ; XREF OUT: 0x00000C84:byte_C84
  FFF4AC96  EC51              mov.l   [r5], r1
  FFF4AC98  6632              mov.l   #3, r2
  FFF4AC9A  390600            bsr.w   sub_FFF4ACA0  ; XREF OUT: 0xFFF4ACA0:sub_FFF4ACA0
loc_FFF4AC9D:
  ; XREF IN: 0xFFF4AC65(Code_Near_Jump)
  FFF4AC9D  387DBF            bra.w   sub_FFF46C1A  ; XREF OUT: 0xFFF46C1A:sub_FFF46C1A
