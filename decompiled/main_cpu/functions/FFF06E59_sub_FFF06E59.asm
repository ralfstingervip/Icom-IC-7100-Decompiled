; ============================================================================
; Function: sub_FFF06E59
; Address:  0xFFF06E59 - 0xFFF06EBE (size=101 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B713 (sub_FFF1B612) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Jump]
; ============================================================================

sub_FFF06E59:
  ; XREF IN: 0xFFF1B713(Code_Near_Call)
  FFF06E59  7EA6              push.l  r6
  FFF06E5B  6606              mov.l   #0, r6
  FFF06E5D  736169CD01        add     #1CD69h, r6, r1
  FFF06E62  FB22388A0000      mov.l   #byte_8A38, r2  ; XREF OUT: 0x00008A38:byte_8A38
  FFF06E68  4361              sub     r6, r1
  FFF06E6A  6613              mov.l   #1, r3
  FFF06E6C  05420701          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF06E70  736169CD01        add     #1CD69h, r6, r1
  FFF06E75  FB221CC30000      mov.l   #byte_C31C, r2  ; XREF OUT: 0x0000C31C:byte_C31C
  FFF06E7B  4361              sub     r6, r1
  FFF06E7D  6613              mov.l   #1, r3
  FFF06E7F  052F0701          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF06E83  73616ACD01        add     #1CD6Ah, r6, r1
  FFF06E88  FB221DC30000      mov.l   #byte_C31D, r2  ; XREF OUT: 0x0000C31D:byte_C31D
  FFF06E8E  4361              sub     r6, r1
  FFF06E90  6613              mov.l   #1, r3
  FFF06E92  051C0701          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF06E96  73616BCD01        add     #1CD6Bh, r6, r1
  FFF06E9B  FB221EC30000      mov.l   #byte_C31E, r2  ; XREF OUT: 0x0000C31E:byte_C31E
  FFF06EA1  4361              sub     r6, r1
  FFF06EA3  6613              mov.l   #1, r3
  FFF06EA5  05090701          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF06EA9  73617FCE01        add     #1CE7Fh, r6, r1
  FFF06EAE  FB2232C40000      mov.l   #byte_C432, r2  ; XREF OUT: 0x0000C432:byte_C432
  FFF06EB4  4361              sub     r6, r1
  FFF06EB6  6613              mov.l   #1, r3
  FFF06EB8  7EB6              pop     r6
  FFF06EBA  04F40601          bra.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
