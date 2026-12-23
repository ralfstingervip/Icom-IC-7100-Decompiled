; ============================================================================
; Function: sub_FFF0B833
; Address:  0xFFF0B833 - 0xFFF0B8A1 (size=110 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0AC74 (sub_FFF0AC5C) [Code_Near_Call]
;   <- 0xFFF0B8C9 (sub_FFF0B8A1) [Code_Near_Call]
; ============================================================================

sub_FFF0B833:
  ; XREF IN: 0xFFF0AC74(Code_Near_Call), 0xFFF0B8C9(Code_Near_Call)
  FFF0B833  7EA6              push.l  r6
  FFF0B835  FB52E7E90000      mov.l   #byte_E9E7, r5  ; XREF OUT: 0x0000E9E7:byte_E9E7
  FFF0B83B  711201            add     #1, r1, r2
  FFF0B83E  F457              btst    #7, [r5].b
  FFF0B840  10                beq.s   loc_FFF0B848  ; XREF OUT: 0xFFF0B848:loc_FFF0B848
  FFF0B841  F814FF            mov.b   #-1, [r1]
  FFF0B844  EF26              mov.l   r2, r6
  FFF0B846  2E4E              bra.b   loc_FFF0B894  ; XREF OUT: 0xFFF0B894:loc_FFF0B894
loc_FFF0B848:
  ; XREF IN: 0xFFF0B840(Code_Near_Jump)
  FFF0B848  FB52E4E90000      mov.l   #byte_E9E4, r5  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF0B84E  5855              movu.b  [r5], r5
  FFF0B850  712601            add     #1, r2, r6
  FFF0B853  FD8353            shlr    #3, r5, r3
  FFF0B856  6475              and     #7, r5
  FFF0B858  C313              mov.b   r3, [r1]
  FFF0B85A  C325              mov.b   r5, [r2]
  FFF0B85C  FB22F4E90000      mov.l   #byte_E9F4, r2  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF0B862  66C3              mov.l   #0Ch, r3
  FFF0B864  EF61              mov.l   r6, r1
  FFF0B866  7F8F              smovf
  FFF0B868  62C6              add     #0Ch, r6
  FFF0B86A  FB2210EA0000      mov.l   #byte_EA10, r2  ; XREF OUT: 0x0000EA10:byte_EA10
  FFF0B870  6683              mov.l   #8, r3
  FFF0B872  EF61              mov.l   r6, r1
  FFF0B874  7F8F              smovf
  FFF0B876  6286              add     #8, r6
  FFF0B878  FB2200EA0000      mov.l   #byte_EA00, r2  ; XREF OUT: 0x0000EA00:byte_EA00
  FFF0B87E  6683              mov.l   #8, r3
  FFF0B880  EF61              mov.l   r6, r1
  FFF0B882  7F8F              smovf
  FFF0B884  6286              add     #8, r6
  FFF0B886  FB2208EA0000      mov.l   #byte_EA08, r2  ; XREF OUT: 0x0000EA08:byte_EA08
  FFF0B88C  6683              mov.l   #8, r3
  FFF0B88E  EF61              mov.l   r6, r1
  FFF0B890  7F8F              smovf
  FFF0B892  6286              add     #8, r6
loc_FFF0B894:
  ; XREF IN: 0xFFF0B846(Code_Near_Jump)
  FFF0B894  FB523E8A0000      mov.l   #byte_8A3E, r5  ; XREF OUT: 0x00008A3E:byte_8A3E
  FFF0B89A  F05F              bclr    #7, [r5].b
  FFF0B89C  EF61              mov.l   r6, r1
  FFF0B89E  3F6601            rtsd    #4, r6-r6
