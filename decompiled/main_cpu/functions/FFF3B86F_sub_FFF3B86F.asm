; ============================================================================
; Function: sub_FFF3B86F
; Address:  0xFFF3B86F - 0xFFF3B899 (size=42 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF53CE1 (sub_FFF53CE1) [Code_Near_Call]
;   -> 0xFFF53EA4 (sub_FFF53EA4) [Code_Near_Call]
;   -> 0xFFF5406F (sub_FFF5406F) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B86F:
  ; XREF IN: 0xFFF86E20(Data_Offset)
  FFF3B86F  05728401          bsr.a   sub_FFF53CE1  ; XREF OUT: 0xFFF53CE1:sub_FFF53CE1
  FFF3B873  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B879  5C45              movu.w  [r4], r5
  FFF3B87B  6215              add     #1, r5
  FFF3B87D  D345              mov.w   r5, [r4]
  FFF3B87F  05258601          bsr.a   sub_FFF53EA4  ; XREF OUT: 0xFFF53EA4:sub_FFF53EA4
  FFF3B883  05EC8701          bsr.a   sub_FFF5406F  ; XREF OUT: 0xFFF5406F:sub_FFF5406F
  FFF3B887  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B88D  D351              mov.w   r1, [r5]
  FFF3B88F  6611              mov.l   #1, r1
  FFF3B891  051C00FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B895  04503BFD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
