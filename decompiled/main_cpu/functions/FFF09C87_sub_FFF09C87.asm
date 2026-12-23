; ============================================================================
; Function: sub_FFF09C87
; Address:  0xFFF09C87 - 0xFFF09CB5 (size=46 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF0735C (sub_FFF0735C) [Code_Near_Call]
;   -> 0xFFF08304 (sub_FFF08304) [Code_Near_Call]
;   -> 0xFFF03751 (sub_FFF03751) [Code_Near_Call]
; ============================================================================

sub_FFF09C87:
  ; XREF IN: 0xFFF7DBC4(Data_Offset)
  FFF09C87  7EA6              push.l  r6
  FFF09C89  6040              sub     #4, sp
  FFF09C8B  EF13              mov.l   r1, r3
  FFF09C8D  FB22C6890000      mov.l   #byte_89C6, r2  ; XREF OUT: 0x000089C6:byte_89C6
  FFF09C93  EF01              mov.l   sp, r1
  FFF09C95  5B33              movu.b  r3, r3
  FFF09C97  39C5D6            bsr.w   sub_FFF0735C  ; XREF OUT: 0xFFF0735C:sub_FFF0735C
  FFF09C9A  EF01              mov.l   sp, r1
  FFF09C9C  3968E6            bsr.w   sub_FFF08304  ; XREF OUT: 0xFFF08304:sub_FFF08304
  FFF09C9F  6626              mov.l   #2, r6
  FFF09CA1  7701FFFF00        cmp     #0FFFFh, r1
  FFF09CA6  12                beq.s   loc_FFF09CB0  ; XREF OUT: 0xFFF09CB0:loc_FFF09CB0
  FFF09CA7  05AA9AFF          bsr.a   sub_FFF03751  ; XREF OUT: 0xFFF03751:sub_FFF03751
  FFF09CAB  6101              cmp     #0, r1
  FFF09CAD  1B                bne.s   loc_FFF09CB0  ; XREF OUT: 0xFFF09CB0:loc_FFF09CB0
  FFF09CAE  6606              mov.l   #0, r6
loc_FFF09CB0:
  ; XREF IN: 0xFFF09CA6(Code_Near_Jump), 0xFFF09CAD(Code_Near_Jump)
  FFF09CB0  EF61              mov.l   r6, r1
  FFF09CB2  3F6602            rtsd    #8, r6-r6
