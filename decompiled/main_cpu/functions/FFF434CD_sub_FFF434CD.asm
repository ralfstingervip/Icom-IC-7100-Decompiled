; ============================================================================
; Function: sub_FFF434CD
; Address:  0xFFF434CD - 0xFFF43507 (size=58 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF10A2C (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF3F3EC (sub_FFF3F28A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3F726 (sub_FFF3F726) [Code_Near_Call]
; ============================================================================

sub_FFF434CD:
  ; XREF IN: 0xFFF10A2C(Code_Near_Call), 0xFFF3F3EC(Code_Near_Call), 0xFFF08501(Data_Offset)
  FFF434CD  7EA6              push.l  r6
  FFF434CF  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF434D5  5B16              movu.b  r1, r6
  FFF434D7  4436              cmp     [r3], r6
  FFF434D9  200C              beq.b   loc_FFF434E5  ; XREF OUT: 0xFFF434E5:loc_FFF434E5
  FFF434DB  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF434E1  F054              bset    #4, [r5].b
  FFF434E3  C336              mov.b   r6, [r3]
loc_FFF434E5:
  ; XREF IN: 0xFFF434D9(Code_Near_Jump)
  FFF434E5  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF434EB  F457              btst    #7, [r5].b
  FFF434ED  2117              bne.b   loc_FFF43504  ; XREF OUT: 0xFFF43504:loc_FFF43504
  FFF434EF  FB52E7D50000      mov.l   #byte_D5E7, r5  ; XREF OUT: 0x0000D5E7:byte_D5E7
  FFF434F5  5851              movu.b  [r5], r1
  FFF434F7  052FC2FF          bsr.a   sub_FFF3F726  ; XREF OUT: 0xFFF3F726:sub_FFF3F726
  FFF434FB  FB52E1C20000      mov.l   #byte_C2E1, r5  ; XREF OUT: 0x0000C2E1:byte_C2E1
  FFF43501  FE0156            mov.b   r6, [r1, r5]
loc_FFF43504:
  ; XREF IN: 0xFFF434ED(Code_Near_Jump)
  FFF43504  3F6601            rtsd    #4, r6-r6
