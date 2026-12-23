; ============================================================================
; Function: sub_FFF0FB06
; Address:  0xFFF0FB06 - 0xFFF0FB37 (size=49 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0FB43 (sub_FFF0FB37) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF29BF3 (sub_FFF29BF3) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9845B: '\x07\x08\x08\x07'
; ============================================================================

sub_FFF0FB06:
  ; XREF IN: 0xFFF0FB43(Code_Near_Call)
  FFF0FB06  7EA6              push.l  r6
  FFF0FB08  5B16              movu.b  r1, r6
  FFF0FB0A  05E9A001          bsr.a   sub_FFF29BF3  ; XREF OUT: 0xFFF29BF3:sub_FFF29BF3
  FFF0FB0E  6146              cmp     #4, r6
  FFF0FB10  2016              beq.b   loc_FFF0FB26  ; XREF OUT: 0xFFF0FB26:loc_FFF0FB26
  FFF0FB12  6156              cmp     #5, r6
  FFF0FB14  200E              beq.b   loc_FFF0FB22  ; XREF OUT: 0xFFF0FB22:loc_FFF0FB22
  FFF0FB16  FB525484F9FF      mov.l   #unk_FFF98454, r5  ; XREF OUT: 0xFFF98454:unk_FFF98454
  FFF0FB1C  FEC651            movu.b  [r6, r5], r1
  FFF0FB1F  3F6601            rtsd    #4, r6-r6
loc_FFF0FB22:
  ; XREF IN: 0xFFF0FB14(Code_Near_Jump)
  FFF0FB22  6131              cmp     #3, r1
  FFF0FB24  200E              beq.b   loc_FFF0FB32  ; XREF OUT: 0xFFF0FB32:loc_FFF0FB32
loc_FFF0FB26:
  ; XREF IN: 0xFFF0FB10(Code_Near_Jump)
  FFF0FB26  FB525B84F9FF      mov.l   #asc_FFF9845B, r5; "\a\b\b\a"  ; XREF OUT: 0xFFF9845B:asc_FFF9845B
  FFF0FB2C  FEC151            movu.b  [r1, r5], r1
  FFF0FB2F  3F6601            rtsd    #4, r6-r6
loc_FFF0FB32:
  ; XREF IN: 0xFFF0FB24(Code_Near_Jump)
  FFF0FB32  6651              mov.l   #5, r1
  FFF0FB34  3F6601            rtsd    #4, r6-r6
