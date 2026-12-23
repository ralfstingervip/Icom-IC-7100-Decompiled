; ============================================================================
; Function: sub_FFF17A50
; Address:  0xFFF17A50 - 0xFFF17A7D (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C7BB (sub_FFF1C774) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
; ============================================================================

sub_FFF17A50:
  ; XREF IN: 0xFFF1C7BB(Code_Near_Call)
  FFF17A50  6E68              pushm   r6-r8
  FFF17A52  6648              mov.l   #4, r8
  FFF17A54  FB62F4F1F7FF      mov.l   #byte_FFF7F1F4, r6; BE32 data -> 0xFFF9E2BC  ; XREF OUT: 0xFFF7F1F4:byte_FFF7F1F4
  FFF17A5A  FB721BBE0000      mov.l   #byte_BE1B, r7  ; XREF OUT: 0x0000BE1B:byte_BE1B
loc_FFF17A60:
  ; XREF IN: 0xFFF17A78(Code_Near_Jump)
  FFF17A60  EF71              mov.l   r7, r1
  FFF17A62  754346            mov.l   #46h, r3 ; 'F'
  FFF17A65  754220            mov.l   #20h, r2 ; ' '
  FFF17A68  7F88              sstr.b
  FFF17A6A  EF71              mov.l   r7, r1
  FFF17A6C  FD2A62            mov.l   [r6+], r2
  FFF17A6F  717746            add     #46h, r7, r7 ; 'F'
  FFF17A72  05953000          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF17A76  6018              sub     #1, r8
  FFF17A78  21E8              bne.b   loc_FFF17A60  ; XREF OUT: 0xFFF17A60:loc_FFF17A60
  FFF17A7A  3F6803            rtsd    #0Ch, r6-r8
