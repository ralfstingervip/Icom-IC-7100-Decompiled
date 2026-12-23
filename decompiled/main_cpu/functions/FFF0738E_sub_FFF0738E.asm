; ============================================================================
; Function: sub_FFF0738E
; Address:  0xFFF0738E - 0xFFF073B4 (size=38 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF07D87 (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF08962 (sub_FFF0894A) [Code_Near_Call]
;   <- 0xFFF0A7A4 (sub_FFF0A78D) [Code_Near_Call]
;   <- 0xFFF0B175 (sub_FFF0B146) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AAD3 (sub_FFF1AAD3) [Code_Near_Call]
;   -> 0xFFF1A96B (sub_FFF1A96B) [Code_Near_Call]
; ============================================================================

sub_FFF0738E:
  ; XREF IN: 0xFFF07D87(Code_Near_Call), 0xFFF08962(Code_Near_Call), 0xFFF0A7A4(Code_Near_Call), 0xFFF0B175(Code_Near_Call)
  FFF0738E  6E67              pushm   r6-r7
  FFF07390  6622              mov.l   #2, r2
  FFF07392  EF16              mov.l   r1, r6
  FFF07394  053F3701          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF07398  6607              mov.l   #0, r7
  FFF0739A  6101              cmp     #0, r1
  FFF0739C  2013              beq.b   loc_FFF073AF  ; XREF OUT: 0xFFF073AF:loc_FFF073AF
  FFF0739E  EF61              mov.l   r6, r1
  FFF073A0  05CB3501          bsr.a   sub_FFF1A96B  ; XREF OUT: 0xFFF1A96B:sub_FFF1A96B
  FFF073A4  6111              cmp     #1, r1
  FFF073A6  2909              blt.b   loc_FFF073AF  ; XREF OUT: 0xFFF073AF:loc_FFF073AF
  FFF073A8  75516D            cmp     #6Dh, r1 ; 'm'
  FFF073AB  2A04              bgt.b   loc_FFF073AF  ; XREF OUT: 0xFFF073AF:loc_FFF073AF
  FFF073AD  EF17              mov.l   r1, r7
loc_FFF073AF:
  ; XREF IN: 0xFFF0739C(Code_Near_Jump), 0xFFF073A6(Code_Near_Jump), 0xFFF073AB(Code_Near_Jump)
  FFF073AF  5B71              movu.b  r7, r1
  FFF073B1  3F6702            rtsd    #8, r6-r7
