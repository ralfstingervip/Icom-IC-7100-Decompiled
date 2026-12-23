; ============================================================================
; Function: sub_FFF0B727
; Address:  0xFFF0B727 - 0xFFF0B75E (size=55 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF0A9AF (sub_FFF0A9AF) [Code_Near_Call]
;   -> 0xFFF0A9AF (sub_FFF0A9AF) [Code_Near_Jump]
; ============================================================================

sub_FFF0B727:
  ; XREF IN: 0xFFF7DCA8(Data_Offset)
  FFF0B727  6E67              pushm   r6-r7
  FFF0B729  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0B72F  C15103            mov.b   3[r5], [r1]
  FFF0B732  EF17              mov.l   r1, r7
  FFF0B734  B0D9              movu.b  3[r5], r1
  FFF0B736  FB62F0060000      mov.l   #byte_6F0, r6  ; XREF OUT: 0x000006F0:byte_6F0
  FFF0B73C  051CF200          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF0B740  6011              sub     #1, r1
  FFF0B742  6C31              shll    #3, r1
  FFF0B744  4B16              add     r1, r6
  FFF0B746  EC62              mov.l   [r6], r2
  FFF0B748  717101            add     #1, r7, r1
  FFF0B74B  6613              mov.l   #1, r3
  FFF0B74D  3962F2            bsr.w   sub_FFF0A9AF  ; XREF OUT: 0xFFF0A9AF:sub_FFF0A9AF
  FFF0B750  F8142D            mov.b   #2Dh, [r1] ; '-'
  FFF0B753  A86A              mov.l   4[r6], r2
  FFF0B755  6211              add     #1, r1
  FFF0B757  6613              mov.l   #1, r3
  FFF0B759  6F67              popm    r6-r7
  FFF0B75B  3854F2            bra.w   sub_FFF0A9AF  ; XREF OUT: 0xFFF0A9AF:sub_FFF0A9AF
