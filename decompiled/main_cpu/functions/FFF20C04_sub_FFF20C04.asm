; ============================================================================
; Function: sub_FFF20C04
; Address:  0xFFF20C04 - 0xFFF20C2A (size=38 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF20C04:
  ; XREF IN: 0xFFF7F2D4(Data_Offset)
  FFF20C04  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF20C0A  5845              movu.b  [r4], r5
  FFF20C0C  FB122A0CF2FF      mov.l   #sub_FFF20C2A, r1  ; XREF OUT: 0xFFF20C2A:sub_FFF20C2A
  FFF20C12  FB22840CF2FF      mov.l   #sub_FFF20C84, r2  ; XREF OUT: 0xFFF20C84:sub_FFF20C84
  FFF20C18  6604              mov.l   #0, r4
  FFF20C1A  7543C8            mov.l   #-38h, r3
  FFF20C1D  755530            cmp     #30h, r5 ; '0'
  FFF20C20  14                beq.s   loc_FFF20C24  ; XREF OUT: 0xFFF20C24:loc_FFF20C24
  FFF20C21  75437D            mov.l   #7Dh, r3 ; '}'
loc_FFF20C24:
  ; XREF IN: 0xFFF20C20(Code_Near_Jump)
  FFF20C24  392CE0            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF20C27  6611              mov.l   #1, r1
  FFF20C29  02                rts
