; ============================================================================
; Function: sub_FFF11C20
; Address:  0xFFF11C20 - 0xFFF11C5D (size=61 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11AB4 (sub_FFF11A7B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF28862 (sub_FFF28862) [Code_Near_Call]
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
; ============================================================================

sub_FFF11C20:
  ; XREF IN: 0xFFF11AB4(Code_Near_Call)
  FFF11C20  7EA6              push.l  r6
  FFF11C22  FB62872C0000      mov.l   #byte_2C87, r6  ; XREF OUT: 0x00002C87:byte_2C87
  FFF11C28  EF61              mov.l   r6, r1
  FFF11C2A  754314            mov.l   #14h, r3
  FFF11C2D  754220            mov.l   #20h, r2 ; ' '
  FFF11C30  7F88              sstr.b
  FFF11C32  EF61              mov.l   r6, r1
  FFF11C34  FB2256EA0000      mov.l   #byte_EA56, r2  ; XREF OUT: 0x0000EA56:byte_EA56
  FFF11C3A  754314            mov.l   #14h, r3
  FFF11C3D  7F8F              smovf
  FFF11C3F  EF61              mov.l   r6, r1
  FFF11C41  754214            mov.l   #14h, r2
  FFF11C44  051E6C01          bsr.a   sub_FFF28862  ; XREF OUT: 0xFFF28862:sub_FFF28862
  FFF11C48  EF61              mov.l   r6, r1
  FFF11C4A  754214            mov.l   #14h, r2
  FFF11C4D  051D9700          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF11C51  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11C57  C75165            mov.b   r1, 65h[r5]
  FFF11C5A  3F6601            rtsd    #4, r6-r6
