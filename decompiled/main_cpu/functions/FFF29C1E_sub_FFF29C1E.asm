; ============================================================================
; Function: sub_FFF29C1E
; Address:  0xFFF29C1E - 0xFFF29C5B (size=61 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF29C60 (sub_FFF29C5B) [Code_Near_Call]
;   <- 0xFFF51266 (sub_FFF51217) [Code_Near_Call]
;   <- 0xFFF515DF (sub_FFF51590) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF29B69 (sub_FFF29B69) [Code_Near_Call]
;   -> 0xFFF29C03 (sub_FFF29C03) [Code_Near_Call]
; ============================================================================

sub_FFF29C1E:
  ; XREF IN: 0xFFF29C60(Code_Near_Call), 0xFFF51266(Code_Near_Call), 0xFFF515DF(Code_Near_Call)
  FFF29C1E  7EA6              push.l  r6
  FFF29C20  5B16              movu.b  r1, r6
  FFF29C22  6156              cmp     #5, r6
  FFF29C24  2030              beq.b   loc_FFF29C54  ; XREF OUT: 0xFFF29C54:loc_FFF29C54
  FFF29C26  3943FF            bsr.w   sub_FFF29B69  ; XREF OUT: 0xFFF29B69:sub_FFF29B69
  FFF29C29  6106              cmp     #0, r6
  FFF29C2B  2010              beq.b   loc_FFF29C3B  ; XREF OUT: 0xFFF29C3B:loc_FFF29C3B
  FFF29C2D  6116              cmp     #1, r6
  FFF29C2F  200F              beq.b   loc_FFF29C3E  ; XREF OUT: 0xFFF29C3E:loc_FFF29C3E
  FFF29C31  6126              cmp     #2, r6
  FFF29C33  200E              beq.b   loc_FFF29C41  ; XREF OUT: 0xFFF29C41:loc_FFF29C41
  FFF29C35  6136              cmp     #3, r6
  FFF29C37  2013              beq.b   loc_FFF29C4A  ; XREF OUT: 0xFFF29C4A:loc_FFF29C4A
  FFF29C39  2E1B              bra.b   loc_FFF29C54  ; XREF OUT: 0xFFF29C54:loc_FFF29C54
loc_FFF29C3B:
  ; XREF IN: 0xFFF29C2B(Code_Near_Jump)
  FFF29C3B  6601              mov.l   #0, r1
  FFF29C3D  0E                bra.s   loc_FFF29C43  ; XREF OUT: 0xFFF29C43:loc_FFF29C43
loc_FFF29C3E:
  ; XREF IN: 0xFFF29C2F(Code_Near_Jump)
  FFF29C3E  6611              mov.l   #1, r1
  FFF29C40  0B                bra.s   loc_FFF29C43  ; XREF OUT: 0xFFF29C43:loc_FFF29C43
loc_FFF29C41:
  ; XREF IN: 0xFFF29C33(Code_Near_Jump)
  FFF29C41  6621              mov.l   #2, r1
loc_FFF29C43:
  ; XREF IN: 0xFFF29C3D(Code_Near_Jump), 0xFFF29C40(Code_Near_Jump)
  FFF29C43  39C0FF            bsr.w   sub_FFF29C03  ; XREF OUT: 0xFFF29C03:sub_FFF29C03
  FFF29C46  EF15              mov.l   r1, r5
  FFF29C48  2E0E              bra.b   loc_FFF29C56  ; XREF OUT: 0xFFF29C56:loc_FFF29C56
loc_FFF29C4A:
  ; XREF IN: 0xFFF29C37(Code_Near_Jump)
  FFF29C4A  FB42C855F8FF      mov.l   #unk_FFF855C8, r4  ; XREF OUT: 0xFFF855C8:unk_FFF855C8
  FFF29C50  FE6145            mov.l   [r1, r4], r5
  FFF29C53  0B                bra.s   loc_FFF29C56  ; XREF OUT: 0xFFF29C56:loc_FFF29C56
loc_FFF29C54:
  ; XREF IN: 0xFFF29C24(Code_Near_Jump), 0xFFF29C39(Code_Near_Jump)
  FFF29C54  6605              mov.l   #0, r5
loc_FFF29C56:
  ; XREF IN: 0xFFF29C48(Code_Near_Jump), 0xFFF29C53(Code_Near_Jump)
  FFF29C56  EF51              mov.l   r5, r1
  FFF29C58  3F6601            rtsd    #4, r6-r6
