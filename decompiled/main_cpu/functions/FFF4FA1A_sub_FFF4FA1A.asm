; ============================================================================
; Function: sub_FFF4FA1A
; Address:  0xFFF4FA1A - 0xFFF4FA47 (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2F6E4 (sub_FFF2F639) [Code_Near_Call]
; ============================================================================

sub_FFF4FA1A:
  ; XREF IN: 0xFFF2F6E4(Code_Near_Call)
  FFF4FA1A  FB42403F0000      mov.l   #byte_3F40, r4  ; XREF OUT: 0x00003F40:byte_3F40
  FFF4FA20  5845              movu.b  [r4], r5
  FFF4FA22  6105              cmp     #0, r5
  FFF4FA24  201A              beq.b   loc_FFF4FA3E  ; XREF OUT: 0xFFF4FA3E:loc_FFF4FA3E
  FFF4FA26  6135              cmp     #3, r5
  FFF4FA28  1A                bne.s   loc_FFF4FA32  ; XREF OUT: 0xFFF4FA32:loc_FFF4FA32
  FFF4FA29  754312            mov.l   #12h, r3
  FFF4FA2C  754220            mov.l   #20h, r2 ; ' '
  FFF4FA2F  7F88              sstr.b
  FFF4FA31  02                rts
loc_FFF4FA32:
  ; XREF IN: 0xFFF4FA28(Code_Near_Jump)
  FFF4FA32  FB22CDE80000      mov.l   #byte_E8CD, r2  ; XREF OUT: 0x0000E8CD:byte_E8CD
  FFF4FA38  754312            mov.l   #12h, r3
  FFF4FA3B  7F8F              smovf
  FFF4FA3D  02                rts
loc_FFF4FA3E:
  ; XREF IN: 0xFFF4FA24(Code_Near_Jump)
  FFF4FA3E  754312            mov.l   #12h, r3
  FFF4FA41  754220            mov.l   #20h, r2 ; ' '
  FFF4FA44  7F88              sstr.b
  FFF4FA46  02                rts
